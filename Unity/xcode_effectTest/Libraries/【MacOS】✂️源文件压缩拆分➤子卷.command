#!/usr/bin/env bash
# 仅渲染自述：标题红色加粗，编号正文蓝色常规字重；非彩色终端输出纯文本。
# JOBS_INPUT_CHOICE_STYLE_BEGIN
# 控制码只发送到支持样式的终端。
# >>> Jobs Homebrew regional downloads >>>
# 仅在已决定下载时查出口。响应只取地区码，不记录 IP。
jobs_brew_region() {
  local region="" trace=""
  trace="$(/usr/bin/curl -q -fsS --proto '=https' --connect-timeout 2 --max-time 3 --max-filesize 4096 \
    https://www.cloudflare.com/cdn-cgi/trace 2>/dev/null)" || trace=""
  region="$(printf '%s\n' "$trace" | LC_ALL=C /usr/bin/awk '/^loc=/{n++; if ($0 ~ /^loc=[A-Z][A-Z]$/) code=substr($0,5)} END{if (n==1) print code}')"
  case "$region" in XX|T1|'') printf '%s\n' unknown ;; *) printf '%s\n' "$region" ;; esac
}

# 保留用户环境和 brew.env 中的源、认证、代理与空值，不转发凭据。
jobs_brew_pinned() {
  local prefix="$1" cfg base="${XDG_CONFIG_HOME:-${HOMEBREW_XDG_CONFIG_HOME:-}}"
  local keys='HOMEBREW_(API_DOMAIN|BOTTLE_DOMAIN|ARTIFACT_DOMAIN(_NO_FALLBACK)?|BREW_GIT_REMOTE|CORE_GIT_REMOTE|NO_INSTALL_FROM_API|CURLRC|CURL_PATH|CURL_SPEED_(TIME|LIMIT)|DOCKER_REGISTRY_(BASIC_AUTH_)?TOKEN|GITHUB_PACKAGES_AUTH)'
  [ -z "${HOMEBREW_API_DOMAIN+x}\
${HOMEBREW_BOTTLE_DOMAIN+x}\
${HOMEBREW_ARTIFACT_DOMAIN+x}\
${HOMEBREW_ARTIFACT_DOMAIN_NO_FALLBACK+x}\
${HOMEBREW_CURLRC+x}\
${HOMEBREW_CURL_PATH+x}\
${HOMEBREW_DOCKER_REGISTRY_TOKEN+x}\
${HOMEBREW_DOCKER_REGISTRY_BASIC_AUTH_TOKEN+x}\
${HOMEBREW_GITHUB_PACKAGES_AUTH+x}\
${HOMEBREW_BREW_GIT_REMOTE+x}\
${HOMEBREW_CORE_GIT_REMOTE+x}\
${HOMEBREW_NO_INSTALL_FROM_API+x}\
${HOMEBREW_CURL_SPEED_TIME+x}\
${HOMEBREW_CURL_SPEED_LIMIT+x}" ] || return 0
  if [ -n "$base" ]; then base="$base/homebrew"; else base="$HOME/.homebrew"; fi
  for cfg in /etc/homebrew/brew.env "$prefix/etc/homebrew/brew.env" "$base/brew.env"; do
    [ -e "$cfg" ] || continue
    [ -r "$cfg" ] || return 0
    /usr/bin/grep -Eiq "^[[:space:]]*(export[[:space:]]+)?($keys|(http|https|all|no)_proxy)[[:space:]]*(=|$)" "$cfg" && return 0
  done
  return 1
}

# 只采信完整的首段与文件类型。探测样本不写入 Homebrew 缓存。
jobs_brew_sample() {
  local url="$1" family="$2" sample="$3" stats magic
  shift 3
  case "$url" in
    https://ghcr.io/v2/homebrew/core/*) set -- -H 'Authorization: Bearer QQ==' ;;
    *) set -- ;;
  esac
  stats="$(/usr/bin/curl -q -fsSL --proto '=https' --proto-redir '=https' "--$family" "$@" \
    --connect-timeout 2 --max-time 4 --range 0-65535 --max-filesize 65536 \
    -D "$sample.headers" -o "$sample" -w '%{http_code} %{size_download} %{speed_download}' "$url" 2>/dev/null)" || return 1
  case "$stats" in '206 65536 '*) ;; *) return 1 ;; esac
  LC_ALL=C /usr/bin/grep -Eiq '^content-range:[[:space:]]*bytes 0-65535/[0-9]+[[:space:]]*$' "$sample.headers" || return 1
  magic="$(/usr/bin/od -An -tx1 -N2 "$sample" | /usr/bin/tr -d '[:space:]')"
  case "$url/$magic" in *.json/7b*|*.json/5b*|*.tar.gz/1f8b|*/blobs/sha256:*/1f8b) ;; *) return 1 ;; esac
  stats="${stats##* }"
  printf '%s\n' "${stats%%.*}"
}

# 从当前 brew 解析的实际包名和摘要构造等价探测。未识别时仅验证 API。
jobs_brew_object() {
  local binary="$1" action="$2" item="" filename="" tag="" blob="" cached
  local cache="${HOMEBREW_CACHE:-$HOME/Library/Caches/Homebrew}"
  shift 2
  for cached in "$cache"/api/internal/packages.*.jws.json; do
    [ -f "$cached" ] || continue
    cached="${cached##*/}"
    case "$cached" in *[!a-zA-Z0-9._-]*) continue ;; esac
    mirror_path="api/internal/$cached"
    direct="https://formulae.brew.sh/$mirror_path"
    break
  done
  case "$action" in install|upgrade|reinstall|fetch) ;; *) return 0 ;; esac
  for item in "$@"; do
    case "$item" in --cask|--build-from-source|-s) return 0 ;; -*) item=""; continue ;; *) break ;; esac
  done
  if [ -z "$item" ] && [ "$action" = upgrade ]; then
    item="$("$binary" outdated --formula --quiet 2>/dev/null | /usr/bin/sed -n '1p')" || return 0
  fi
  item="${item#homebrew/core/}"
  case "$item" in ''|-*|*[!a-zA-Z0-9_.@-]*) return 0 ;; esac
  filename="$("$binary" --cache --formula "$item" 2>/dev/null)" || return 0
  filename="${filename##*/}"
  case "$filename" in *[!a-zA-Z0-9_.@-]*) return 0 ;; *--"$item"--*.bottle*.tar.gz) ;; *) return 0 ;; esac
  filename="${filename#*--}"
  tag="${filename%.bottle*}"
  tag="${tag##*.}"
  [ -x /usr/bin/jq ] || return 0
  blob="$("$binary" info --formula --json=v2 "$item" 2>/dev/null | /usr/bin/jq -er --arg tag "$tag" --arg name "$item" '
    .formulae[0] | select(.tap=="homebrew/core" and .name==$name) | .bottle.stable.files[$tag] |
    select(.sha256 | test("^[a-f0-9]{64}$")) | select(.url==("https://ghcr.io/v2/homebrew/core/"+($name | gsub("@";"/"))+"/blobs/sha256:"+ .sha256)) | .url' 2>/dev/null)" || return 0
  direct="$blob"
  mirror_path="${item//@/%40}-${filename#*--}"
}

# 同一组 IPv4/IPv6 并行试取。仅明确大陆出口时探测境内镜像，重试也遵守地区限制。
jobs_brew_routes() (
  [ -z "${ZSH_VERSION:-}" ] || setopt LOCAL_OPTIONS NO_NOMATCH
  local IFS=" " url=""
  local binary="$1" prefix region group groups root family work speed best=0 pid pids="" n=0
  local mirror_path=api/formula.jws.json direct=https://formulae.brew.sh/api/formula.jws.json
  local tuna=https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles ustc=https://mirrors.ustc.edu.cn/homebrew-bottles
  export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_ANALYTICS=1 HOMEBREW_API_AUTO_UPDATE_SECS=86400
  prefix="$("$binary" --prefix 2>/dev/null)" || return 1
  case "$prefix" in /*) ;; *) return 1 ;; esac
  if jobs_brew_pinned "$prefix"; then printf '%s\n' pinned; return 0; fi
  for url in "$@"; do
    case "$url" in
      "$binary"|homebrew/core/*|homebrew/cask/*) ;;
      */*|--dry-run|--help) printf '%s\n' pinned; return 0 ;;
    esac
  done
  region="${JOBS_DOWNLOAD_REGION:-$(jobs_brew_region)}"
  groups=direct
  case "$region" in
    CN|cn)
      groups="mirror direct"
      [ -z "${JOBS_BREW_AVOID:-}" ] && [ "${JOBS_BREW_RETRY_ROUND:-1}" = 1 ] || groups=all ;;
  esac
  jobs_brew_object "$@" || return 1
  work="$(/usr/bin/mktemp -d "${TMPDIR:-/tmp}/jobs-brew-probe.XXXXXXXX")" || return 1
  trap '/bin/rm -f -- "$work"/probe*; /bin/rmdir "$work" 2>/dev/null || :' EXIT
  trap 'exit 130' INT
  trap 'exit 143' TERM
  printf 'Homebrew 出口 %s，探测 %s\n' "$region" "$mirror_path" >&2
  : > "$work/probe0.ok" || return 1
  for group in $(printf '%s\n' "$groups"); do
    pids=""
    for root in official "$tuna" "$ustc"; do
      case "$group/$root" in direct/https:*|mirror/official) continue ;; esac
      [ "$groups" = direct ] || [ "$root" != "${JOBS_BREW_AVOID:-}" ] || continue
      url="$root/$mirror_path"
      [ "$root" != official ] || url="$direct"
      for family in ipv4 ipv6; do
        n=$((n+1))
        (
          speed="$(jobs_brew_sample "$url" "$family" "$work/probe$n")" || exit 0
          case "$speed" in ''|*[!0-9]*|0) exit 0 ;; esac
          printf '%s %s %s\n' "$speed" "$root" "$family" > "$work/probe$n.ok"
        ) &
        pids="$pids $!"
      done
    done
    for pid in $(printf '%s\n' "$pids"); do wait "$pid" || :; done
    best="$(/usr/bin/awk '($1>m){m=$1} END{printf "%.0f",m+0}' "$work"/probe*.ok 2>/dev/null)" || best=0
    [ "$best" -lt 131072 ] || break
    [ "$group" != mirror ] || printf 'Homebrew 首选线路不可用或低于 128 KiB/s，检测备用源。\n' >&2
  done
  [ "$best" -gt 0 ] || return 1
  LC_ALL=C /usr/bin/sort -nr "$work"/probe*.ok
)
# 下载配置仅在这次调用有效。原执行器留在当前 Shell，保留停止标记和安装归属。
jobs_brew_via_route() {
  local jobs_routes="" jobs_family="" jobs_source="" jobs_bps="" jobs_rc="" jobs_result=0
  local jobs_round="${JOBS_BREW_RETRY_ROUND:-1}" jobs_limit=32768 jobs_seconds=25
  local -a jobs_invocation
  jobs_invocation=("$@")
  while [ "$#" -gt 0 ]; do
    case "${1##*/}" in brew) break ;; esac
    shift
  done
  case "${2:-}" in
    update|upgrade|install|fetch|reinstall)
      jobs_routes="$(jobs_brew_routes "$@")" || {
        jobs_result=$?
        case "$jobs_result" in 129|130|143) return "$jobs_result" ;; esac
        printf '%s\n' 'Homebrew 未取得有效样本，沿用原下载配置。' >&2
      }
      ;;
  esac
  if [ -z "$jobs_routes" ] || [ "$jobs_routes" = pinned ]; then
    "${jobs_invocation[@]}"
    return $?
  fi
  case "$jobs_round" in ''|*[!0-9]*) jobs_round=1 ;; esac
  if [ "$jobs_round" -ge 3 ] && [ "$((jobs_round%3))" -eq 0 ]; then
    printf '%s\n' 'Homebrew 本轮使用原下载路径和默认速度限制。' >&2
    "${jobs_invocation[@]}"
    return $?
  fi
  if [ "$jobs_round" -gt 1 ]; then
    jobs_limit=8192
    jobs_seconds=45
    case "$jobs_routes" in *$'\n'*) jobs_routes="${jobs_routes#*$'\n'}" ;; esac
  fi
  IFS=' ' read -r jobs_bps jobs_source jobs_family <<< "${jobs_routes%%$'\n'*}"
  case "$jobs_source" in
    https://mirrors.*)
      local -x HOMEBREW_API_DOMAIN="$jobs_source/api"
      case " $* " in *' --cask '*|*' update '*) ;; *) local -x HOMEBREW_BOTTLE_DOMAIN="$jobs_source" ;; esac
      ;;
  esac
  printf 'Homebrew %s → %s (%s, %s KiB/s)\n' "$2" "$jobs_source" "$jobs_family" "$((jobs_bps/1024))" >&2
  jobs_rc="$(/usr/bin/mktemp "${TMPDIR:-/tmp}/jobs-brew-curl.XXXXXXXX")" || return 1
  if ! printf '%s\n' "--$jobs_family" '--connect-timeout 10' "--speed-time $jobs_seconds" "--speed-limit $jobs_limit" > "$jobs_rc"; then
    /bin/rm -f -- "$jobs_rc"
    return 1
  fi
  local -x HOMEBREW_CURLRC="$jobs_rc"
  "${jobs_invocation[@]}" || jobs_result=$?
  /bin/rm -f -- "$jobs_rc"
  return "$jobs_result"
}
# 镜像安装器只在与独立官方内容逐字节一致后交给原安装路径。
jobs_brew_installer() (
  local download_status=0 dir official=https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh region
  dir="$(/usr/bin/mktemp -d "${TMPDIR:-/tmp}/jobs-installer.XXXXXXXX")" || return 1
  trap '/bin/rm -f -- "$dir/main" "$dir/mirror"; /bin/rmdir "$dir" 2>/dev/null || :' EXIT
  trap 'exit 130' INT
  trap 'exit 143' TERM
  region="${JOBS_DOWNLOAD_REGION:-$(jobs_brew_region)}"
  set -- -q -fsSL --proto '=https' --proto-redir '=https' --connect-timeout 5 --max-time 15 --speed-limit 8192 --speed-time 6
  [ "$region" != cn ] || region=CN
  if [ "$region" != CN ]; then
    /usr/bin/curl "$@" "$official" -o "$dir/main" || {
      download_status=$?
      case "$download_status" in 129|130|143) return "$download_status" ;; esac
      /bin/rm -f -- "$dir/main"
    }
    if [ "$download_status" -eq 0 ] && [ ! -s "$dir/main" ]; then
      printf '%s\n' 'Homebrew 官方安装器响应为空，内容校验失败，未执行安装。' >&2
      return 65
    fi
  fi
  if [ ! -s "$dir/main" ]; then
    if [ "$region" = CN ]; then
      /usr/bin/curl "$@" https://mirrors.ustc.edu.cn/misc/brew-install.sh -o "$dir/mirror" || {
        download_status=$?
        case "$download_status" in 129|130|143) return "$download_status" ;; esac
        /bin/rm -f -- "$dir/mirror"
      }
    fi
    /usr/bin/curl "$@" -H 'Accept: application/vnd.github.raw+json' 'https://api.github.com/repos/Homebrew/install/contents/install.sh?ref=HEAD' -o "$dir/main" || {
      download_status=$?
      case "$download_status" in 129|130|143) return "$download_status" ;; esac
      /usr/bin/curl "$@" "$official" -o "$dir/main" || return $?
    }
    if [ -s "$dir/mirror" ] && /usr/bin/cmp -s "$dir/main" "$dir/mirror"; then
      /bin/mv "$dir/mirror" "$dir/main" || return 1
      printf '%s\n' 'Homebrew 中科大安装器已通过官方内容核对。' >&2
    fi
  fi
  if [ "$(/usr/bin/head -1 "$dir/main")" != '#!/bin/bash' ] || ! /bin/bash -n "$dir/main"; then
    printf '%s\n' 'Homebrew 官方安装器内容校验失败，未执行安装。' >&2
    return 65
  fi
  /bin/cat "$dir/main"
)
jobs_brew_launch_installer() {
  local installer_text
  installer_text="$(jobs_brew_installer)" || return $?
  "$@" /bin/bash -c "$installer_text"
}
# <<< Jobs Homebrew regional downloads <<<

jobs_prompt_color_ready() {
  [ -z "${NO_COLOR+x}" ] && [ -n "${TERM:-}" ] && [ "${TERM:-}" != dumb ] &&
    [ "${PLAIN_OUTPUT:-0}" != 1 ] && [ "${IS_SOURCETREE_RUNTIME:-0}" != 1 ] &&
    ! /usr/bin/env | LC_ALL=C /usr/bin/grep -qiE '^(SOURCETREE|SOURCE_TREE)'
}
# 提示整段红色加粗，普通输出保留原有样式。
jobs_prompt_format() {
  /usr/bin/awk -v color="${1:-0}" -v lines="${2:-0}" -v role="${3:-prompt}" '
    function render(value) {
      if (color && role == "display") return value
      gsub(esc "\\[[0-?]*[ -/]*[@-~]", "", value)
      if (color && role == "prompt" && value != "") return esc "[1;31m" value esc "[0m"
      return value
    }
    BEGIN { esc = sprintf("%c", 27); first = 1 }
    {
      if (lines == 2) {
        if (!first) printf "%s\n", render(pending)
        pending = $0
        first = 0
        next
      }
      if (!lines && !first) printf "\n"
      printf "%s", render($0)
      if (lines) printf "\n"
      first = 0
    }
    END {
      if (lines == 2 && !first) {
        sub(sprintf("%c", 1) "$", "", pending)
        printf "%s", render(pending)
      }
    }
  '
}
# read 的命令替换会使 stdout 成为管道，按输入与提示所在 stderr 判断终端。
jobs_prompt_render() {
  local jobs_prompt_color=0
  if [ -t 0 ] && [ -t 2 ] && jobs_prompt_color_ready; then jobs_prompt_color=1; fi
  printf "%s" "$1" | jobs_prompt_format "$jobs_prompt_color" 0
}
# 仅放在显示链末端；tee 在此函数之前接收纯文本，不把 ANSI 写入日志。
jobs_prompt_stream() {
  local jobs_prompt_color=0
  if [ -t 1 ] && jobs_prompt_color_ready; then jobs_prompt_color=1; fi
  jobs_prompt_format "$jobs_prompt_color" 1 display
}
# 显示管道保留原末尾换行；只删除本轮追加的最后一个结束标记。
jobs_prompt_filter() {
  local jobs_prompt_color=0
  if [ -t 1 ] && jobs_prompt_color_ready; then jobs_prompt_color=1; fi
  { /bin/cat; printf '\001'; } | jobs_prompt_format "$jobs_prompt_color" 2 "${1:-display}"
}
# 仅包装原 printf/echo/print 展示，原参数、尾换行与显示命令退出码保持不变。
jobs_prompt_output() {
  local jobs_prompt_status=0 jobs_prompt_stderr=0 jobs_prompt_arg="" jobs_prompt_previous=""
  local jobs_prompt_role=plain
  if [ -t 0 ]; then jobs_prompt_role=prompt; fi
  if [ "${1:-}" = print ]; then
    for jobs_prompt_arg in "$@"; do
      case "$jobs_prompt_arg" in -?*u2*|-u2) jobs_prompt_stderr=1 ;; esac
      if [ "$jobs_prompt_previous" = -u ] && [ "$jobs_prompt_arg" = 2 ]; then jobs_prompt_stderr=1; fi
      jobs_prompt_previous="$jobs_prompt_arg"
      [ "$jobs_prompt_arg" != -- ] || break
    done
  fi
  if [ -n "${ZSH_VERSION:-}" ]; then
    if [ "$jobs_prompt_stderr" = 1 ]; then
      "$@" 2>&1 | jobs_prompt_filter "$jobs_prompt_role" >&2
      jobs_prompt_status=$(( ${pipestatus[1]} != 0 ? ${pipestatus[1]} : ${pipestatus[2]} ))
    else
      "$@" | jobs_prompt_filter "$jobs_prompt_role"
      jobs_prompt_status=$(( ${pipestatus[1]} != 0 ? ${pipestatus[1]} : ${pipestatus[2]} ))
    fi
  elif [ -n "${BASH_VERSION:-}" ]; then
    "$@" | jobs_prompt_filter "$jobs_prompt_role"
    jobs_prompt_status=$(( ${PIPESTATUS[0]} != 0 ? ${PIPESTATUS[0]} : ${PIPESTATUS[1]} ))
  else
    "$@" | jobs_prompt_filter "$jobs_prompt_role"
    jobs_prompt_status=$?
  fi
  return "$jobs_prompt_status"
}
# 仅替换日志 primitive 的 tee：磁盘同步追加纯文，终端保留普通日志原色。
jobs_prompt_tee() {
  local jobs_prompt_log="$1" jobs_prompt_line="" jobs_prompt_newline=0
  while :; do
    jobs_prompt_line=""
    if IFS= read -r jobs_prompt_line; then jobs_prompt_newline=1; else jobs_prompt_newline=0; [ -n "$jobs_prompt_line" ] || break; fi
    if [ "$jobs_prompt_newline" = 1 ]; then
      { printf '%s\n' "$jobs_prompt_line"; printf '\001'; } | jobs_prompt_format 0 2 >> "$jobs_prompt_log" || return $?
      printf '%s\n' "$jobs_prompt_line" | jobs_prompt_filter || return $?
    else
      { printf '%s' "$jobs_prompt_line"; printf '\001'; } | jobs_prompt_format 0 2 >> "$jobs_prompt_log" || return $?
      printf '%s' "$jobs_prompt_line" | jobs_prompt_filter || return $?
    fi
  done
}
# JOBS_INPUT_CHOICE_STYLE_END

jobs_intro_style() {
  local intro_color=0
  if [ -t 1 ] && [ -n "${TERM:-}" ] && [ "${TERM:-}" != dumb ] &&
     [ -z "${NO_COLOR+x}" ] && [ "${PLAIN_OUTPUT:-0}" != 1 ] &&
     [ "${IS_SOURCETREE_RUNTIME:-0}" != 1 ]; then
    intro_color=1
  fi
  /usr/bin/awk -v color="$intro_color" -v role="${1:-body}" '
    BEGIN { esc = sprintf("%c", 27) }
    {
      gsub(esc "\\[[0-9;]*m", "")
      gsub(/\\(033|e|x1[bB])\[[0-9;]*m/, "")
      if (!color || $0 ~ /^[[:space:]]*$/) { print; next }
      numbered = ($0 ~ /^[[:space:]➤ℹ🔹✔⚠]*([0-9]+[、.)）]|[0-9]+️⃣|[-•])/)
      heading = ($0 ~ /^[[:space:]]*#{1,6}[[:space:]]/ || $0 ~ /[：:][[:space:]]*$/ || $0 ~ /^[[:space:]]*[=━─-]{3}/)
      title = (!numbered && (role == "title" || heading))
      if (role == "auto" && !seen && !numbered) title = 1
      if ($0 !~ /^[[:space:]]*[=━─-]+[[:space:]]*$/) seen = 1
      printf "%s%s%s\n", esc (title ? "[1;31m" : "[0;34m"), $0, esc "[0m"
    }
  '
}
set -euo pipefail

SCRIPT_BASENAME=$(basename "$0" | sed 's/\.[^.]*$//')
LOG_FILE="/tmp/${SCRIPT_BASENAME}.log"
: > "$LOG_FILE"

log()            { echo -e "$1" | jobs_prompt_tee "$LOG_FILE"; }
color_echo()     { log "\033[1;32m$1\033[0m"; }
info_echo()      { log "\033[1;34mℹ $1\033[0m"; }
success_echo()   { log "\033[1;32m✔ $1\033[0m"; }
warn_echo()      { log "\033[1;33m⚠ $1\033[0m"; }
warm_echo()      { log "\033[1;33m$1\033[0m"; }
note_echo()      { log "\033[1;35m➤ $1\033[0m"; }
error_echo()     { log "\033[1;31m✖ $1\033[0m"; }
err_echo()       { log "\033[1;31m$1\033[0m"; }
debug_echo()     { log "\033[1;35m🐞 $1\033[0m"; }
highlight_echo() { log "\033[1;36m🔹 $1\033[0m"; }
gray_echo()      { log "\033[0;90m$1\033[0m"; }
bold_echo()      { log "\033[1m$1\033[0m"; }
underline_echo() { log "\033[4m$1\033[0m"; }

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"

get_cpu_arch() {
  [[ $(uname -m) == "arm64" ]] && echo "arm64" || echo "x86_64"
}

inject_shellenv_block() {
  local profile_file="$1"
  local shellenv_cmd="$2"

  [[ -z "$profile_file" || -z "$shellenv_cmd" ]] && return 0

  if [[ ! -f "$profile_file" ]]; then
    touch "$profile_file"
    note_echo "已创建配置文件：$profile_file"
  fi

  if grep -Fq "$shellenv_cmd" "$profile_file"; then
    note_echo "已在 $profile_file 中检测到 Homebrew shellenv 配置，跳过注入"
  else
    {
      echo ""
      echo "# >>> Homebrew shellenv (added by ${SCRIPT_BASENAME}) >>>"
      echo "$shellenv_cmd"
      echo "# <<< Homebrew shellenv <<<"
    } >>"$profile_file"
    success_echo "已向 $profile_file 写入 Homebrew shellenv 配置"
  fi
}

install_homebrew() {
  local arch
  arch="$(get_cpu_arch)"
  local shell_path="${SHELL##*/}"
  local profile_file=""
  local brew_bin=""
  local shellenv_cmd=""

  if ! command -v brew &>/dev/null; then
    warn_echo "🧩 未检测到 Homebrew，正在安装中...（架构：$arch）"

    if [[ "$arch" == "arm64" ]]; then
      jobs_brew_launch_installer || {
        error_echo "❌ Homebrew 安装失败（arm64）"
        exit 1
      }
      brew_bin="/opt/homebrew/bin/brew"
    else
      jobs_brew_launch_installer || {
        error_echo "❌ Homebrew 安装失败（x86_64）"
        exit 1
      }
      brew_bin="/usr/local/bin/brew"
    fi

    success_echo "✅ Homebrew 安装成功"

    shellenv_cmd="eval \"\$(${brew_bin} shellenv)\""
    case "$shell_path" in
      zsh)  profile_file="$HOME/.zprofile" ;;
      bash) profile_file="$HOME/.bash_profile" ;;
      *)    profile_file="$HOME/.profile" ;;
    esac
    inject_shellenv_block "$profile_file" "$shellenv_cmd"

    eval "$(${brew_bin} shellenv)"

  else
    info_echo "🔄 Homebrew 已安装。是否执行更新？"
    jobs_prompt_output echo "👉 按 [Enter] 继续：将依次执行  brew update && brew upgrade && brew cleanup && brew doctor && brew -v"
    jobs_prompt_output echo "👉 输入任意字符后回车：跳过更新"

    local confirm
    IFS= read -r confirm
    if [[ -z "$confirm" ]]; then
      info_echo "⏳ 正在更新 Homebrew..."
      jobs_brew_via_route brew update       || { error_echo "❌ brew update 失败"; return 1; }
      jobs_brew_via_route brew upgrade      || { error_echo "❌ brew upgrade 失败"; return 1; }
      brew cleanup      || { error_echo "❌ brew cleanup 失败"; return 1; }
      brew doctor       || { warn_echo  "⚠️  brew doctor 有警告/错误，请按提示处理"; }
      brew -v           || { warn_echo  "⚠️  打印 brew 版本失败（可忽略）"; }
      success_echo "✅ Homebrew 已更新"
    else
      note_echo "⏭️ 已选择跳过 Homebrew 更新"
    fi
  fi
}

install_fzf() {
  if ! command -v fzf &>/dev/null; then
    note_echo "📦 未检测到 fzf，正在通过 Homebrew 安装..."
    jobs_brew_via_route brew install fzf || { error_echo "❌ fzf 安装失败"; exit 1; }
    success_echo "✅ fzf 安装成功"
  else
    info_echo "🔄 fzf 已安装。是否执行升级？"
    jobs_prompt_output echo "👉 按 [Enter] 继续：将依次执行  brew upgrade fzf && brew cleanup"
    jobs_prompt_output echo "👉 输入任意字符后回车：跳过升级"

    local confirm
    IFS= read -r confirm
    if [[ -z "$confirm" ]]; then
      info_echo "⏳ 正在升级 fzf..."
      jobs_brew_via_route brew upgrade fzf       || { error_echo "❌ fzf 升级失败"; return 1; }
      brew cleanup           || { warn_echo  "⚠️  brew cleanup 执行时有警告"; }
      success_echo "✅ fzf 已升级到最新版本"
    else
      note_echo "⏭️ 已选择跳过 fzf 升级"
    fi
  fi
}

MAX_CHUNK_BYTES=$((50 * 1024 * 1024))
MAX_CHUNK_LABEL="50 MB"
TARGET_DIR=""

format_mb_to_gb() {
  local mb="$1"
  awk -v mb="$mb" 'BEGIN { printf "%.3f", mb / 1024 }'
}

format_bytes_human() {
  local bytes="$1"
  awk -v b="$bytes" 'BEGIN {
    split("B KiB MiB GiB TiB", u, " ")
    i = 1
    while (b >= 1024 && i < 5) {
      b /= 1024
      i++
    }
    if (i == 1) printf "%d %s", b, u[i]
    else printf "%.2f %s", b, u[i]
  }'
}

mb_to_bytes() {
  local mb="$1"
  awk -v mb="$mb" 'BEGIN { printf "%.0f", mb * 1024 * 1024 }'
}

get_file_size_bytes() {
  stat -f %z "$1"
}

calc_balanced_chunk_size_bytes() {
  local file_size_bytes="$1"
  local limit_bytes="$2"

  if (( file_size_bytes <= limit_bytes )); then
    echo "$file_size_bytes"
    return 0
  fi

  local divisor_count
  divisor_count=$(awk -v n="$file_size_bytes" -v l="$limit_bytes" 'BEGIN { printf "%d", int(n / (l + 1)) + 1 }')
  (( divisor_count < 2 )) && divisor_count=2

  local chunk_size_bytes
  chunk_size_bytes=$(awk -v n="$file_size_bytes" -v d="$divisor_count" 'BEGIN { printf "%d", int(n / d) }')
  (( chunk_size_bytes < 1 )) && chunk_size_bytes=1

  echo "$chunk_size_bytes"
}

choose_split_standard() {
  local selected_key=""

  echo ""
  note_echo "请选择拆分标准："

  if command -v fzf &>/dev/null; then
    local -a options=(
      "50MB|脚本当前标准（警告线，默认）"
      "100MiB|GitHub 仓库限制线标准"
      "2GB|GitHub Releases 标准"
      "CUSTOM|自定义标准（单位：MB）"
    )

    selected_key="$(printf '%s
' "${options[@]}" |       fzf         --prompt='请选择拆分标准（Enter 确认，默认 50MB）> '         --height=10         --layout=reverse         --border         --delimiter='|'         --with-nth=2         --select-1         --exit-0 | cut -d'|' -f1)"

    [[ -z "$selected_key" ]] && selected_key="50MB"
  else
    warn_echo "未检测到 fzf，当前步骤将自动回退为数字输入模式。"
    jobs_prompt_output echo "👉 直接按 [Enter]：使用脚本当前标准（50MB，警告线）"
    jobs_prompt_output echo "👉 输入 1 后回车：使用 GitHub 仓库限制线标准（100 MiB）"
    jobs_prompt_output echo "👉 输入 2 后回车：使用 GitHub Releases 标准（2GB）"
    jobs_prompt_output echo "👉 输入 3 后回车：使用自定义标准（单位：MB）"

    local choice
    IFS= read -r choice

    case "$choice" in
      "") selected_key="50MB" ;;
      1)  selected_key="100MiB" ;;
      2)  selected_key="2GB" ;;
      3)  selected_key="CUSTOM" ;;
      *)  selected_key="50MB" ;;
    esac
  fi

  case "$selected_key" in
    50MB)
      MAX_CHUNK_BYTES=$((50 * 1024 * 1024))
      MAX_CHUNK_LABEL="50 MB"
      info_echo "已选择脚本当前标准：50 MB（上限，约 $(format_mb_to_gb 50) GB）"
      ;;
    100MiB)
      MAX_CHUNK_BYTES=$((100 * 1024 * 1024))
      MAX_CHUNK_LABEL="100 MiB"
      info_echo "已选择 GitHub 仓库限制线标准：100 MiB（上限，约 $(format_mb_to_gb 100) GB）"
      ;;
    2GB)
      MAX_CHUNK_BYTES=$((1900 * 1024 * 1024))
      MAX_CHUNK_LABEL="GitHub Releases 安全上限（1900 MiB）"
      info_echo "已选择 GitHub Releases 安全标准：1900 MiB（严格小于 2 GiB）"
      ;;
    CUSTOM)
      local custom_mb
      while true; do
        echo ""
        note_echo "请输入自定义拆分标准（单位：MB，必须大于 0，可带小数）："
        IFS= read -r custom_mb

        if [[ ! "$custom_mb" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
          warn_echo "输入无效：必须是大于 0 的数字，例如 50、100、512、1024、2048。"
          continue
        fi

        if ! awk -v n="$custom_mb" 'BEGIN { exit !(n > 0) }'; then
          warn_echo "输入无效：必须大于 0。"
          continue
        fi

        local custom_gb
        custom_gb="$(format_mb_to_gb "$custom_mb")"
        echo ""
        info_echo "你输入的是：${custom_mb} MB（约 ${custom_gb} GB）"
        jobs_prompt_output echo "👉 直接按 [Enter]：确认使用这个标准"
        jobs_prompt_output echo "👉 输入任意字符后回车：重新输入"

        local confirm_custom
        IFS= read -r confirm_custom
        if [[ -z "$confirm_custom" ]]; then
          MAX_CHUNK_BYTES="$(mb_to_bytes "$custom_mb")"
          MAX_CHUNK_LABEL="${custom_mb} MB"
          success_echo "已选择自定义标准：${custom_mb} MB（约 ${custom_gb} GB）"
          break
        else
          note_echo "已取消本次输入，请重新设置。"
        fi
      done
      ;;
    *)
      MAX_CHUNK_BYTES=$((50 * 1024 * 1024))
      MAX_CHUNK_LABEL="50 MB"
      warn_echo "未识别的选项，已自动使用脚本当前标准：50 MB（上限，约 $(format_mb_to_gb 50) GB）"
      ;;
  esac
}

print_intro() {
  bold_echo "======== 大文件拆分为子卷脚本（${SCRIPT_BASENAME}）========" | jobs_intro_style title
  note_echo "功能概要：" | jobs_intro_style title
  echo "  1. 在目标目录中查找达到拆分阈值的文件（不递归子目录）；" | jobs_intro_style body
  echo "  2. 针对每一个大文件：" | jobs_intro_style body
  echo "     - 创建与去掉后缀名后的文件名同名的子卷目录；" | jobs_intro_style body
  echo "     - 按你选择的拆分标准拆分成多个子卷文件；" | jobs_intro_style body
  echo "     - 子卷命名形如：原文件名@001of005（代表第 1/5 卷）；" | jobs_intro_style body
  echo "     - 拆分成功后，询问是否删除源文件。" | jobs_intro_style body
  echo "" | jobs_intro_style body
  gray_echo "注意：文件名中不能包含 '/'，因此示例中的“1/5”会用“001of005”的形式替代。" | jobs_intro_style body
  echo "" | jobs_intro_style body
  note_echo "按 [Enter] 继续，或 Ctrl+C 退出..." | jobs_intro_style body | jobs_prompt_filter
  IFS= read -r _
}

run_self_check_interactive() {
  echo ""
  note_echo "是否进行环境自检？"
  jobs_prompt_output echo "👉 按 [Enter] 跳过自检（直接开始工作）；"
  jobs_prompt_output echo "👉 输入任意字符后回车：开始执行 Homebrew / fzf 自检和安装/升级。"
  local answer
  IFS= read -r answer
  if [[ -n "$answer" ]]; then
    note_echo "开始环境自检..."
    install_homebrew
    install_fzf
    success_echo "环境自检完成"
  else
    note_echo "已跳过环境自检"
  fi
}

choose_target_directory() {
  echo ""
  jobs_prompt_output note_echo "请拖入要处理的【目标目录】，然后回车。"
  jobs_prompt_output echo "👉 直接按 [Enter]：使用脚本所在目录：$SCRIPT_DIR"
  local input
  IFS= read -r input

  if [[ -z "$input" ]]; then
    TARGET_DIR="$SCRIPT_DIR"
  else
    # 去掉可能包裹的引号和末尾的斜杠
    input="${input%/}"
    if [[ "${input:0:1}" == "'" && "${input: -1}" == "'" ]] || \
       [[ "${input:0:1}" == '"' && "${input: -1}" == '"' ]]; then
      input="${input:1:${#input}-2}"
    fi

    if [[ ! -d "$input" ]]; then
      error_echo "指定路径不是有效目录：$input"
      exit 1
    fi
    TARGET_DIR="$(cd "$input" && pwd)"
  fi

  info_echo "本次操作的目标目录为：$TARGET_DIR"
}

split_one_file() {
  local file="$1"
  local filename
  filename=$(basename "$file")
  local dirname
  dirname=$(dirname "$file")

  local base_no_ext="$filename"
  if [[ "$filename" == *.* ]]; then
    base_no_ext="${filename%.*}"
  fi
  local subdir="$dirname/$base_no_ext"

  note_echo "开始处理大文件：$filename"

  if [[ -e "$subdir" && ! -d "$subdir" ]]; then
    error_echo "同名路径已存在且不是目录，无法创建子卷目录：$subdir"
    return 1
  fi

  if [[ ! -d "$subdir" ]]; then
    mkdir -p "$subdir" || { error_echo "创建子卷目录失败：$subdir"; return 1; }
    info_echo "已创建子卷目录：$subdir"
  fi

  local tmp_prefix="$subdir/.tmp_${filename}_part_"
  rm -f "${tmp_prefix}"* 2>/dev/null || true

  local file_size_bytes
  file_size_bytes=$(get_file_size_bytes "$file")

  local actual_chunk_size_bytes
  actual_chunk_size_bytes=$(calc_balanced_chunk_size_bytes "$file_size_bytes" "$MAX_CHUNK_BYTES")

  local estimated_main_parts
  estimated_main_parts=$(awk -v n="$file_size_bytes" -v s="$actual_chunk_size_bytes" 'BEGIN { printf "%d", int(n / s) }')

  local remainder_bytes
  remainder_bytes=$(awk -v n="$file_size_bytes" -v s="$actual_chunk_size_bytes" 'BEGIN { printf "%d", n % s }')

  note_echo "拆分上限：${MAX_CHUNK_LABEL}（$(format_bytes_human "$MAX_CHUNK_BYTES")）"
  info_echo "本文件大小：$(format_bytes_human "$file_size_bytes")"
  info_echo "本文件实际主卷大小：$(format_bytes_human "$actual_chunk_size_bytes")；预计主卷数：${estimated_main_parts}；尾卷余数：$(format_bytes_human "$remainder_bytes")"

  if ! split -b "$actual_chunk_size_bytes" -d -a 3 -- "$file" "$tmp_prefix"; then
    error_echo "split 命令执行失败，跳过此文件：$filename"
    rm -f "${tmp_prefix}"* 2>/dev/null || true
    return 1
  fi

  local parts=()
  while IFS= read -r p; do
    parts+=("$p")
  done < <(find "$subdir" -maxdepth 1 -type f -name ".tmp_${filename}_part_*" -print 2>/dev/null | LC_ALL=C sort)

  if [[ ${#parts[@]} -eq 0 ]]; then
    error_echo "未生成任何子卷文件，疑似 split 失败，保留源文件：$filename"
    return 1
  fi

  local total=${#parts[@]}
  local width=${#total}
  local i=1

  for p in "${parts[@]}"; do
    local index_padded total_padded
    printf -v index_padded "%0${width}d" "$i"
    printf -v total_padded "%0${width}d" "$total"
    local newpart="$subdir/${filename}@${index_padded}of${total_padded}"
    mv -f -- "$p" "$newpart" || {
      error_echo "重命名子卷失败：$p"
      rm -f "${tmp_prefix}"* 2>/dev/null || true
      return 1
    }
    i=$((i + 1))
  done

  success_echo "文件 $filename 已成功拆分为 $total 个子卷，位于目录：$subdir"

  echo ""
  warn_echo "是否删除源文件？（高危操作）"
  jobs_prompt_output echo "👉 直接按 [Enter]：删除源文件 $filename"
  jobs_prompt_output echo "👉 输入任意字符后回车：保留源文件"
  local confirm
  IFS= read -r confirm
  if [[ -z "$confirm" ]]; then
    if rm -f -- "$file"; then
      success_echo "已删除源文件：$filename"
    else
      error_echo "删除源文件失败：$filename"
    fi
  else
    note_echo "已选择保留源文件：$filename"
  fi
}

split_large_files() {
  note_echo "正在扫描目录中超过拆分上限（${MAX_CHUNK_LABEL}）的文件（不递归子目录）..."
  local large_files=()
  local f
  while IFS= read -r f; do
    local file_size_bytes
    file_size_bytes=$(get_file_size_bytes "$f")
    if (( file_size_bytes > MAX_CHUNK_BYTES )); then
      large_files+=("$f")
    fi
  done < <(find "$TARGET_DIR" -maxdepth 1 -type f -print 2>/dev/null | LC_ALL=C sort)

  if [[ ${#large_files[@]} -eq 0 ]]; then
    info_echo "未在 $TARGET_DIR 中找到任何超过 ${MAX_CHUNK_LABEL} 的文件，任务结束。"
    return 0
  fi

  note_echo "共找到 ${#large_files[@]} 个待拆分文件："
  local f
  for f in "${large_files[@]}"; do
    echo "  - $(basename "$f")"
  done

  echo ""
  jobs_prompt_output note_echo "按 [Enter] 开始按顺序处理上述文件，或 Ctrl+C 取消。"
  IFS= read -r _

  for f in "${large_files[@]}"; do
    split_one_file "$f"
    echo ""
  done

  success_echo "所有大文件拆分流程已结束。"
}

main() {
  print_intro
  run_self_check_interactive
  choose_split_standard
  choose_target_directory
  split_large_files
}

main "$@"

