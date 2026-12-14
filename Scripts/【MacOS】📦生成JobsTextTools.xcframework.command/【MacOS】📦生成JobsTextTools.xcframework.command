#!/bin/zsh
# shell: zsh
# 脚本自述：
# - 脚本名称：【MacOS】📦生成JobsTextTools.xcframework.command
# - 核心用途：从当前 Swift workspace 的 JobsTextTools Pod Scheme 归档真机与模拟器切片，生成可分发 XCFramework。
# - 影响范围：只写入仓库 build/XCFrameworkDemo 忽略目录和系统临时日志，不修改源码、Podfile、Pods 工程或签名配置。
# - 运行提示：运行后会先打印内置自述；按回车确认后才开始归档，可按 Ctrl+C 取消。

# >>> Jobs terminal style protection v1 >>>
# 临时保护当前终端配色，业务进程自行管理原有退出清理。
jobs_terminal_style_run() {
    # 无法可靠保存原色时，沿用脚本已有的纯文本约定。
    jobs_terminal_style_plain() {
        PLAIN_OUTPUT=1
        NO_COLOR=1
        FORCE_COLOR=0
        CLICOLOR=0
        ANSI_COLORS_DISABLED=1
        npm_config_color=false
        export PLAIN_OUTPUT NO_COLOR FORCE_COLOR CLICOLOR ANSI_COLORS_DISABLED npm_config_color
        if "$@"; then
            jobs_style_exit_status=0
        else
            jobs_style_exit_status=$?
        fi
        exit "$jobs_style_exit_status"
    }
    if [ ! -t 0 ] || [ ! -t 1 ] || [ -z "${TERM:-}" ] ||
       [ "${TERM:-}" = dumb ] || [ "${NO_COLOR+x}" = x ] ||
       [ "${PLAIN_OUTPUT:-0}" = 1 ] || [ "${IS_SOURCETREE_RUNTIME:-0}" = 1 ] ||
       env | LC_ALL=C grep -qiE '^(SOURCETREE|SOURCE_TREE)'; then
        if "$@"; then
            jobs_style_exit_status=0
        else
            jobs_style_exit_status=$?
        fi
        exit "$jobs_style_exit_status"
    fi
    if [ -n "${TMUX:-}${STY:-}" ]; then
        jobs_terminal_style_plain "$@"
    fi
    jobs_style_tty=$(tty 2>/dev/null) || jobs_terminal_style_plain "$@"
    if ! ps -o pgid= -o tpgid= -p "$$" 2>/dev/null |
         LC_ALL=C awk 'NF == 2 && $1 == $2 && $1 > 0 { foreground = 1 } END { exit !foreground }'; then
        jobs_terminal_style_plain "$@"
    fi
    case ${JOBS_TERMINAL_STYLE_OWNER:-} in
        ''|*[!0-9]*) ;;
        *)
            if [ "${JOBS_TERMINAL_STYLE_TTY:-}" = "$jobs_style_tty" ] &&
               kill -0 "$JOBS_TERMINAL_STYLE_OWNER" 2>/dev/null; then
                if "$@"; then
                    jobs_style_exit_status=0
                else
                    jobs_style_exit_status=$?
                fi
                exit "$jobs_style_exit_status"
            fi
            ;;
    esac
    jobs_style_stty=$(stty -g 2>/dev/null < /dev/tty) || jobs_terminal_style_plain "$@"
    jobs_style_saved=''
    jobs_style_saved_rows=''
    jobs_style_applied_rows=''
    jobs_style_changed=0
    jobs_style_applied_complete=0
    jobs_style_query_active=0
    jobs_style_recovery=''
    jobs_style_exit_status=0
    jobs_style_esc=$(printf '\033')
    jobs_style_bel=$(printf '\007')
    # 只接受本次请求对应的 RGB 响应；非协议输入使本次探测失败。
    jobs_terminal_style_query() {
        jobs_style_query_key=$1
        printf '\033]%s;?\007' "$jobs_style_query_key" > /dev/tty || return 1
        jobs_style_reply=''
        for jobs_style_attempt in 1 2 3; do
            jobs_style_piece=$(dd bs=256 count=1 2>/dev/null < /dev/tty)
            jobs_style_reply=$jobs_style_reply$jobs_style_piece
            case $jobs_style_reply in
                *"$jobs_style_bel"|*"$jobs_style_esc\\") break ;;
                '') ;;
                "$jobs_style_esc"*) ;;
                *) break ;;
            esac
        done
        case $jobs_style_reply in
            "$jobs_style_esc]$jobs_style_query_key;rgb:"*"$jobs_style_bel")
                jobs_style_rgb=${jobs_style_reply#"$jobs_style_esc]$jobs_style_query_key;rgb:"}
                jobs_style_rgb=${jobs_style_rgb%"$jobs_style_bel"}
                ;;
            "$jobs_style_esc]$jobs_style_query_key;rgb:"*"$jobs_style_esc\\")
                jobs_style_rgb=${jobs_style_reply#"$jobs_style_esc]$jobs_style_query_key;rgb:"}
                jobs_style_rgb=${jobs_style_rgb%"$jobs_style_esc\\"}
                ;;
            *) return 1 ;;
        esac
        jobs_style_normalized=$(printf '%s\n' "$jobs_style_rgb" | LC_ALL=C awk -F/ '
            NF != 3 { exit 1 }
            {
                for (i = 1; i <= 3; i++) {
                    h = tolower($i)
                    if (length(h) < 1 || length(h) > 4 || h ~ /[^0-9a-f]/) exit 1
                    n = 0
                    for (j = 1; j <= length(h); j++) n = n * 16 + index("0123456789abcdef", substr(h, j, 1)) - 1
                    value[i] = int(n * 65535 / (16 ^ length(h) - 1) + 0.5)
                }
                printf "%d/%d/%d", value[1], value[2], value[3]
            }
        ') || return 1
        [ -n "$jobs_style_normalized" ]
    }
    # 查询可用不代表终端允许改色，按目标值核对实际生效结果。
    jobs_terminal_style_accepts_target() {
        jobs_style_requested_hex=''
        case $1 in
            10|12) jobs_style_requested_hex=ffffff ;;
            11) jobs_style_requested_hex=000000 ;;
            '4;'*)
                jobs_style_requested_index=0
                for jobs_style_requested_color in 000000 ff5f56 5fd787 ffd75f 5fafff d787ff 5fd7ff eeeeee 9e9e9e ff8787 87ffaf ffff87 87bfff ffafff afffff ffffff; do
                    if [ "4;$jobs_style_requested_index" = "$1" ]; then
                        jobs_style_requested_hex=$jobs_style_requested_color
                        break
                    fi
                    jobs_style_requested_index=$((jobs_style_requested_index + 1))
                done
                ;;
        esac
        [ -n "$jobs_style_requested_hex" ] || return 1
        printf '%s|%s\n' "$jobs_style_normalized" "$jobs_style_requested_hex" | LC_ALL=C awk -F'|' '
            function hexbyte(h) {
                return (index("0123456789abcdef", substr(h, 1, 1)) - 1) * 16 + index("0123456789abcdef", substr(h, 2, 1)) - 1
            }
            {
                if (split($1, actual, "/") != 3 || length($2) != 6) exit 1
                for (i = 1; i <= 3; i++) {
                    difference = actual[i] - hexbyte(substr($2, i * 2 - 1, 2)) * 257
                    if (difference < -255 || difference > 255) exit 1
                }
            }
        '
    }
    # 检测到后续改色时只恢复仍由本次保护持有的项，保留独立恢复入口。
    jobs_terminal_style_cleanup() {
        jobs_style_result=$1
        trap '' HUP INT TERM
        if [ "$jobs_style_query_active" = 1 ]; then
            stty "$jobs_style_stty" 2>/dev/null < /dev/tty || :
            jobs_style_query_active=0
        fi
        if [ "$jobs_style_changed" = 1 ]; then
            jobs_style_cleanup_ok=0
            jobs_style_conflicts=''
            jobs_style_restore_safe=''
            if [ "$jobs_style_applied_complete" = 1 ]; then
                jobs_style_stty=$(stty -g 2>/dev/null < /dev/tty) || jobs_style_stty=''
                if [ -n "$jobs_style_stty" ] && stty -echo -icanon min 0 time 1 2>/dev/null < /dev/tty; then
                    jobs_style_query_active=1
                    jobs_style_cleanup_ok=1
                    while IFS='|' read -r jobs_style_key jobs_style_expected jobs_style_original; do
                        [ -n "$jobs_style_key" ] || continue
                        if ! jobs_terminal_style_query "$jobs_style_key"; then
                            jobs_style_cleanup_ok=0
                            break
                        fi
                        if [ "$jobs_style_normalized" = "$jobs_style_expected" ]; then
                            jobs_style_restore_safe=$jobs_style_restore_safe$jobs_style_original
                        else
                            jobs_style_conflicts="$jobs_style_conflicts $jobs_style_key"
                        fi
                    done <<JOBS_STYLE_APPLIED
$jobs_style_applied_rows
JOBS_STYLE_APPLIED
                    stty "$jobs_style_stty" 2>/dev/null < /dev/tty || jobs_style_cleanup_ok=0
                    jobs_style_query_active=0
                fi
            fi
            if [ "$jobs_style_cleanup_ok" = 1 ] && printf '%s\033[0m' "$jobs_style_restore_safe" > /dev/tty; then
                if [ -z "$jobs_style_conflicts" ]; then
                    rm -f "$jobs_style_recovery"
                    rmdir "${jobs_style_recovery%/*}" 2>/dev/null || :
                else
                    printf '检测到运行期间的配色变更，已保留这些项：%s\n' "$jobs_style_conflicts" >&2
                    printf '确认要覆盖后续改色时才使用恢复入口：sh "%s"\n' "$jobs_style_recovery" >&2
                    [ "$jobs_style_result" -ne 0 ] || jobs_style_result=1
                fi
            else
                printf '终端配色未能安全自动恢复；确认覆盖当前配色后可运行：sh "%s"\n' "$jobs_style_recovery" >&2
                [ "$jobs_style_result" -ne 0 ] || jobs_style_result=1
            fi
        fi
        if [ "${2:-}" = continue ]; then
            jobs_style_cleanup_status=$jobs_style_result
            return 0
        fi
        exit "$jobs_style_result"
    }
    trap 'jobs_terminal_style_cleanup "$jobs_style_exit_status"' 0
    trap 'jobs_style_exit_status=129; exit 129' HUP
    trap 'jobs_style_exit_status=130; exit 130' INT
    trap 'jobs_style_exit_status=143; exit 143' TERM
    if ! stty -echo -icanon min 0 time 1 2>/dev/null < /dev/tty; then
        jobs_terminal_style_plain "$@"
    fi
    jobs_style_query_active=1
    jobs_style_probe_ok=1
    for jobs_style_key in 10 11 12 '4;0' '4;1' '4;2' '4;3' '4;4' '4;5' '4;6' '4;7' '4;8' '4;9' '4;10' '4;11' '4;12' '4;13' '4;14' '4;15'; do
        if ! jobs_terminal_style_query "$jobs_style_key"; then
            jobs_style_probe_ok=0
            break
        fi
        jobs_style_saved=$jobs_style_saved$jobs_style_reply
        jobs_style_saved_rows="$jobs_style_saved_rows$jobs_style_key|$jobs_style_reply
"
    done
    stty "$jobs_style_stty" 2>/dev/null < /dev/tty || { jobs_style_exit_status=1; exit 1; }
    jobs_style_query_active=0
    if [ "$jobs_style_probe_ok" != 1 ]; then
        printf '%s\n' '终端不支持完整配色保存，或启动时收到其它输入；保留原配色并使用纯文本。' >&2
        jobs_terminal_style_plain "$@"
    fi
    jobs_style_recovery_dir=$(umask 077; mktemp -d "${TMPDIR:-/tmp}/jobs-terminal-style.XXXXXX") || jobs_terminal_style_plain "$@"
    jobs_style_recovery=$jobs_style_recovery_dir/restore.sh
    if ! (umask 077; {
        printf '#!/bin/sh\n'
        printf '[ -t 0 ] && [ "$(tty)" = '\''%s'\'' ] || { printf '\''请在原终端运行恢复入口。\\n'\'' >&2; exit 1; }\n' "$jobs_style_tty"
        printf '%s\n' \
            'if [ -t 2 ] && [ -n "${TERM:-}" ] && [ "${TERM:-}" != dumb ] && [ -z "${NO_COLOR+x}" ] &&' \
            '   [ "${PLAIN_OUTPUT:-0}" != 1 ] && [ "${IS_SOURCETREE_RUNTIME:-0}" != 1 ] &&' \
            '   ! /usr/bin/env | LC_ALL=C /usr/bin/grep -iE "^(SOURCETREE|SOURCE_TREE)" >/dev/null; then' \
            '  printf "\033[1;31m%s\033[0m" "本操作会覆盖此终端当前配色。确认恢复脚本启动前的配色，请输入 YES：" >&2' \
            'else' \
            '  printf "%s" "本操作会覆盖此终端当前配色。确认恢复脚本启动前的配色，请输入 YES：" >&2' \
            'fi'
        printf 'IFS= read -r jobs_restore_choice\n[ "$jobs_restore_choice" = YES ] || exit 1\n'
        printf 'printf '\''%%s\\033[0m'\'' '\''%s'\'' > /dev/tty\n' "$jobs_style_saved"
    } > "$jobs_style_recovery"); then
        printf '%s\n' '无法保存终端配色恢复入口；保留原配色并使用纯文本。' >&2
        jobs_terminal_style_plain "$@"
    fi
    printf '正在准备本次终端临时配色；强退后恢复入口：sh "%s"\n' "$jobs_style_recovery" >&2
    jobs_style_changed=1
    printf '\033]10;#ffffff\007\033]11;#000000\007\033]12;#ffffff\007' > /dev/tty
    jobs_style_index=0
    for jobs_style_color in 000000 ff5f56 5fd787 ffd75f 5fafff d787ff 5fd7ff eeeeee 9e9e9e ff8787 87ffaf ffff87 87bfff ffafff afffff ffffff; do
        printf '\033]4;%s;#%s\007' "$jobs_style_index" "$jobs_style_color" > /dev/tty
        jobs_style_index=$((jobs_style_index + 1))
    done
    printf '\033[0m' > /dev/tty
    jobs_style_stty=$(stty -g 2>/dev/null < /dev/tty) || { jobs_style_exit_status=1; exit 1; }
    stty -echo -icanon min 0 time 1 2>/dev/null < /dev/tty || { jobs_style_exit_status=1; exit 1; }
    jobs_style_query_active=1
    jobs_style_probe_ok=1
    jobs_style_targets_ok=1
    while IFS='|' read -r jobs_style_key jobs_style_original; do
        [ -n "$jobs_style_key" ] || continue
        if ! jobs_terminal_style_query "$jobs_style_key"; then
            jobs_style_probe_ok=0
            break
        fi
        jobs_style_applied_rows="$jobs_style_applied_rows$jobs_style_key|$jobs_style_normalized|$jobs_style_original
"
        if ! jobs_terminal_style_accepts_target "$jobs_style_key"; then
            jobs_style_targets_ok=0
        fi
    done <<JOBS_STYLE_ORIGINAL
$jobs_style_saved_rows
JOBS_STYLE_ORIGINAL
    stty "$jobs_style_stty" 2>/dev/null < /dev/tty || { jobs_style_exit_status=1; exit 1; }
    jobs_style_query_active=0
    if [ "$jobs_style_probe_ok" != 1 ]; then
        printf '%s\n' '无法核实本次临时配色，已停止启动业务。' >&2
        jobs_style_exit_status=1
        exit 1
    fi
    jobs_style_applied_complete=1
    if [ "$jobs_style_targets_ok" != 1 ]; then
        jobs_terminal_style_cleanup 0 continue
        jobs_style_changed=0
        if [ "$jobs_style_cleanup_status" != 0 ]; then
            jobs_style_exit_status=1
            exit 1
        fi
        trap 'jobs_style_exit_status=129; exit 129' HUP
        trap 'jobs_style_exit_status=130; exit 130' INT
        trap 'jobs_style_exit_status=143; exit 143' TERM
        printf '%s\n' '终端未接受本次配色，已恢复原配色并使用纯文本。' >&2
        jobs_terminal_style_plain "$@"
    fi
    printf '%s\n' '本次终端已临时使用黑底白字。' >&2
    JOBS_TERMINAL_STYLE_TTY=$jobs_style_tty
    JOBS_TERMINAL_STYLE_OWNER=$$
    export JOBS_TERMINAL_STYLE_TTY JOBS_TERMINAL_STYLE_OWNER
    if "$@"; then
        jobs_style_exit_status=0
    else
        jobs_style_exit_status=$?
    fi
    exit "$jobs_style_exit_status"
}
# 仅监督直接执行的入口；被 source 时不切换配色、不重新执行业务。
jobs_terminal_style_bootstrap() {
    jobs_style_bootstrap_script=$1
    shift
    if [ -n "${ZSH_VERSION:-}" ]; then
        case ${ZSH_EVAL_CONTEXT:-} in
            *:file|*:file:*) return 0 ;;
        esac
    elif [ -n "${BASH_VERSION:-}" ] && [ "${BASH_SOURCE:-$jobs_style_bootstrap_script}" != "$jobs_style_bootstrap_script" ]; then
        return 0
    fi
    if [ "${JOBS_TERMINAL_STYLE_REEXEC:-}" = "$jobs_style_bootstrap_script" ]; then
        unset JOBS_TERMINAL_STYLE_REEXEC
        return 0
    fi
    if [ ! -t 0 ] || [ ! -t 1 ] || [ -z "${TERM:-}" ] ||
       [ "${TERM:-}" = dumb ] || [ "${NO_COLOR+x}" = x ] ||
       [ "${PLAIN_OUTPUT:-0}" = 1 ] || [ "${IS_SOURCETREE_RUNTIME:-0}" = 1 ] ||
       [ -n "${TMUX:-}${STY:-}" ] ||
       env | LC_ALL=C grep -qiE '^(SOURCETREE|SOURCE_TREE)'; then
        return 0
    fi
    case ${JOBS_TERMINAL_STYLE_OWNER:-} in
        ''|*[!0-9]*) ;;
        *)
            if kill -0 "$JOBS_TERMINAL_STYLE_OWNER" 2>/dev/null &&
               [ "${JOBS_TERMINAL_STYLE_TTY:-}" = "$(tty 2>/dev/null)" ]; then
                return 0
            fi
            ;;
    esac
    JOBS_TERMINAL_STYLE_REEXEC=$jobs_style_bootstrap_script
    export JOBS_TERMINAL_STYLE_REEXEC
    jobs_terminal_style_run /bin/zsh "$jobs_style_bootstrap_script" "$@"
    jobs_style_bootstrap_result=$?
    exit "$jobs_style_bootstrap_result"
}
jobs_terminal_style_bootstrap "$0" "$@"
# <<< Jobs terminal style protection v1 <<<

# 仅渲染自述：标题红色加粗，编号正文蓝色常规字重；非彩色终端输出纯文本。
# JOBS_INPUT_CHOICE_STYLE_BEGIN
# 判定当前环境是否允许终端着色。
jobs_prompt_color_ready() {
  [ -z "${NO_COLOR+x}" ] && [ -n "${TERM:-}" ] && [ "${TERM:-}" != dumb ] &&
    [ "${PLAIN_OUTPUT:-0}" != 1 ] && [ "${IS_SOURCETREE_RUNTIME:-0}" != 1 ] &&
    ! /usr/bin/env | LC_ALL=C /usr/bin/grep -iE '^(SOURCETREE|SOURCE_TREE)' >/dev/null
}
# 去掉原有 SGR，提示整段着色并在换行前复位。
jobs_prompt_format() {
  /usr/bin/awk -v mode="$1" '
    function render(value) {
      if (mode == "display") return value
      gsub(esc "\\[[0-9;]*m", "", value)
      if (mode == "prompt" && value != "") return esc "[1;31m" value esc "[0m"
      return value
    }
    BEGIN { esc = sprintf("%c", 27); marker = sprintf("%c", 1) }
    {
      if (NR > 1) printf "%s\n", render(pending)
      pending = $0
    }
    END {
      if (NR) {
        sub(marker "$", "", pending)
        printf "%s", render(pending)
      }
    }
  '
}
# 输出 read 内置提示；Xcode Pod 日志管道中的提示直接交给控制终端。
jobs_prompt_render() {
  if [ -t 0 ] && jobs_prompt_color_ready; then
    if [ -t 2 ]; then
      printf '\033[1;31m%s\033[0m' "$1"
      return
    fi
    if [ "${JOBS_XCODE_POD_PROMPT_TTY:-0}" = 1 ] && [ -p /dev/fd/2 ] &&
       { printf '\033[1;31m%s\033[0m' "$1" > /dev/tty; } 2>/dev/null; then
      return 0
    fi
  fi
  printf '%s' "$1"
}
# 接收纯文本提示，按实际输出流决定直接显示或转到 Xcode Pod 控制终端。
jobs_prompt_filter() {
  local jobs_prompt_mode=plain
  if [ "${1:-0}" = 1 ] && jobs_prompt_color_ready; then
    if [ -t 1 ]; then
      jobs_prompt_mode=prompt
    elif [ "${JOBS_XCODE_POD_PROMPT_TTY:-0}" = 1 ] && [ -p /dev/fd/1 ] && ( : > /dev/tty ) 2>/dev/null; then
      { /bin/cat; printf '\001'; } | jobs_prompt_format prompt > /dev/tty
      return $?
    fi
  fi
  { /bin/cat; printf '\001'; } | jobs_prompt_format "$jobs_prompt_mode"
}
# 渲染与读入配对的提示，支持 zsh print 的显式 stderr 参数。
jobs_prompt_output() {
  local jobs_prompt_status=0 jobs_prompt_stderr=0 jobs_prompt_input_tty=0 jobs_prompt_arg="" jobs_prompt_previous=""
  if [ -t 0 ]; then jobs_prompt_input_tty=1; fi
  if [ -n "${ZSH_VERSION:-}" ] && [ "$1" = print ]; then
    for jobs_prompt_arg in "$@"; do
      case "$jobs_prompt_arg" in -?*u2*|-u2) jobs_prompt_stderr=1 ;; esac
      if [ "$jobs_prompt_previous" = -u ] && [ "$jobs_prompt_arg" = 2 ]; then jobs_prompt_stderr=1; fi
      jobs_prompt_previous="$jobs_prompt_arg"
      [ "$jobs_prompt_arg" != -- ] || break
    done
  fi
  if [ -n "${ZSH_VERSION:-}" ]; then
    if [ "$jobs_prompt_stderr" = 1 ]; then
      "$@" 2>&1 | jobs_prompt_filter "$jobs_prompt_input_tty" >&2
      jobs_prompt_status=$(( ${pipestatus[1]} != 0 ? ${pipestatus[1]} : ${pipestatus[2]} ))
    else
      "$@" | jobs_prompt_filter "$jobs_prompt_input_tty"
      jobs_prompt_status=$(( ${pipestatus[1]} != 0 ? ${pipestatus[1]} : ${pipestatus[2]} ))
    fi
  elif [ -n "${BASH_VERSION:-}" ]; then
    "$@" | jobs_prompt_filter "$jobs_prompt_input_tty"
    jobs_prompt_status=$(( ${PIPESTATUS[0]} != 0 ? ${PIPESTATUS[0]} : ${PIPESTATUS[1]} ))
  else
    "$@" | jobs_prompt_filter "$jobs_prompt_input_tty"
    jobs_prompt_status=$?
  fi
  return "$jobs_prompt_status"
}
# 普通日志保留原终端样式，落盘只写无 ANSI 文本。
jobs_prompt_tee() {
  local jobs_prompt_log="$1" jobs_prompt_line="" jobs_prompt_newline=0 jobs_prompt_mode=plain
  if [ -t 1 ] && jobs_prompt_color_ready; then jobs_prompt_mode=display; fi
  while :; do
    jobs_prompt_line=""
    if IFS= read -r jobs_prompt_line; then jobs_prompt_newline=1; else jobs_prompt_newline=0; [ -n "$jobs_prompt_line" ] || break; fi
    if [ "$jobs_prompt_newline" = 1 ]; then
      { printf '%s\n' "$jobs_prompt_line"; printf '\001'; } | jobs_prompt_format plain >> "$jobs_prompt_log" || return $?
      { printf '%s\n' "$jobs_prompt_line"; printf '\001'; } | jobs_prompt_format "$jobs_prompt_mode" || return $?
    else
      { printf '%s' "$jobs_prompt_line"; printf '\001'; } | jobs_prompt_format plain >> "$jobs_prompt_log" || return $?
      { printf '%s' "$jobs_prompt_line"; printf '\001'; } | jobs_prompt_format "$jobs_prompt_mode" || return $?
      break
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
readonly SCRIPT_DIR="${0:A:h}"
readonly SCRIPT_PATH="${0:A}"
readonly SCRIPT_BASENAME="${0:t:r}"
readonly REPO_ROOT="${SCRIPT_DIR:h:h}"
readonly WORKSPACE_PATH="${REPO_ROOT}/JobsSwiftBaseConfigDemo.xcworkspace"
readonly SCHEME_NAME="JobsTextTools"
readonly PRODUCT_NAME="JobsTextTools"
readonly CONSUMER_DEMO_PATH="${REPO_ROOT}/SwiftDoc.md/iOS Framework 与 XCFramework 打包指南.md/Demo/JobsTextToolsConsumerDemo.swift"
readonly LOG_FILE="${TMPDIR:-/tmp}/${SCRIPT_BASENAME}.log"

typeset OUTPUT_BASE=""
typeset RUN_ID=""
typeset RUN_ROOT=""
typeset DEVICE_ARCHIVE_PATH=""
typeset SIMULATOR_ARCHIVE_PATH=""
typeset XCFRAMEWORK_PATH=""
typeset ZIP_PATH=""
typeset CHECKSUM_PATH=""
typeset DEPLOYMENT_TARGET=""
typeset SIMULATOR_FRAMEWORK_DIR=""

# 同步输出到终端与系统临时日志。
log() {
  print -r -- "$1" | jobs_prompt_tee "$LOG_FILE"
}
# 输出信息日志。
info_echo() {
  log "ℹ $1"
}
# 输出成功日志。
success_echo() {
  log "✔ $1"
}
# 输出警告日志。
warn_echo() {
  log "⚠ $1"
}
# 输出错误日志。
error_echo() {
  log "✖ $1"
}
# 输出步骤说明。
note_echo() {
  log "➤ $1"
}
# 去除拖入路径可能携带的首尾引号和换行。
strip_outer_quotes() {
  local value="$1"
  value="${value%$'\r'}"
  value="${value%$'\n'}"
  value="${value#\"}"
  value="${value%\"}"
  value="${value#\'}"
  value="${value%\'}"
  print -r -- "$value"
}
# 打印运行时内置自述，并等待用户确认。
show_script_intro_and_wait() {
  print -r -- "============================== 脚本自述 ==============================" | jobs_intro_style title
  print -r -- "当前脚本：${SCRIPT_PATH}" | jobs_intro_style body
  print -r -- "核心用途：归档 JobsTextTools 的 iOS 真机与模拟器切片，并生成 XCFramework、ZIP 和 SHA-256。" | jobs_intro_style body
  print -r -- "影响范围：只写入仓库 build/XCFrameworkDemo 忽略目录，不修改工程配置或源码。" | jobs_intro_style body
  print -r -- "日志位置：${LOG_FILE}" | jobs_intro_style body
  print -r -- "取消方式：按 Ctrl+C 终止；确认前不会执行归档或写入构建目录。" | jobs_intro_style body
  print -r -- "=======================================================================" | jobs_intro_style title
  if [[ ! -t 0 ]]; then
    print -r -- "✖ 当前没有可交互输入，请在终端中运行本脚本。" | jobs_intro_style body
    return 1
  fi
  read -r "?$(jobs_prompt_render "👉 已了解脚本用途与影响，按回车继续；按 Ctrl+C 取消：")" _
}
# 初始化日志、输出目录和本轮构建路径。
initialize_runtime() {
  setopt NO_NOMATCH
  setopt PIPE_FAIL
  : > "$LOG_FILE"
  local requested_output="${1:-${REPO_ROOT}/build/XCFrameworkDemo}"
  OUTPUT_BASE="$(strip_outer_quotes "$requested_output")"
  RUN_ID="$(date '+%Y%m%d-%H%M%S')"
  RUN_ROOT="${OUTPUT_BASE}/${SCHEME_NAME}/${RUN_ID}"
  DEVICE_ARCHIVE_PATH="${RUN_ROOT}/Archives/${PRODUCT_NAME}-iOS.xcarchive"
  SIMULATOR_ARCHIVE_PATH="${RUN_ROOT}/Archives/${PRODUCT_NAME}-iOS-Simulator.xcarchive"
  XCFRAMEWORK_PATH="${RUN_ROOT}/${PRODUCT_NAME}.xcframework"
  ZIP_PATH="${RUN_ROOT}/${PRODUCT_NAME}.xcframework.zip"
  CHECKSUM_PATH="${ZIP_PATH}.sha256"
}
# 检查 Xcode 命令、workspace、Scheme 和消费者示例是否可用。
check_environment() {
  local required_command=""
  for required_command in xcodebuild xcrun ditto shasum plutil file; do
    if ! command -v "$required_command" >/dev/null 2>&1; then
      error_echo "缺少命令：${required_command}"
      return 1
    fi
  done
  if [[ ! -d "$WORKSPACE_PATH" ]]; then
    error_echo "找不到 workspace：${WORKSPACE_PATH}"
    return 1
  fi
  if [[ ! -f "$CONSUMER_DEMO_PATH" ]]; then
    error_echo "找不到消费者 Demo：${CONSUMER_DEMO_PATH}"
    return 1
  fi
  if ! xcodebuild -workspace "$WORKSPACE_PATH" -list 2>>"$LOG_FILE" |
      grep -Eq "^[[:space:]]*${SCHEME_NAME}[[:space:]]*$"; then
    error_echo "workspace 中不存在 Scheme：${SCHEME_NAME}"
    return 1
  fi
  DEPLOYMENT_TARGET="$(
    xcodebuild \
      -workspace "$WORKSPACE_PATH" \
      -scheme "$SCHEME_NAME" \
      -configuration Release \
      -sdk iphonesimulator \
      -showBuildSettings 2>>"$LOG_FILE" |
      awk '/IPHONEOS_DEPLOYMENT_TARGET =/ { print $3; exit }'
  )"
  if [[ -z "$DEPLOYMENT_TARGET" ]]; then
    error_echo "无法读取 IPHONEOS_DEPLOYMENT_TARGET。"
    return 1
  fi
  success_echo "环境检查通过：Xcode $(xcodebuild -version | head -n 1)，iOS ${DEPLOYMENT_TARGET}+。"
}
# 创建本轮独立输出目录，避免覆盖历史产物。
prepare_output_directories() {
  mkdir -p "${RUN_ROOT}/Archives"
  info_echo "本轮输出目录：${RUN_ROOT}"
}
# 归档 iOS 真机 Framework 切片。
archive_device_framework() {
  note_echo "开始归档 iOS 真机切片。"
  xcodebuild archive \
    -workspace "$WORKSPACE_PATH" \
    -scheme "$SCHEME_NAME" \
    -configuration Release \
    -destination "generic/platform=iOS" \
    -archivePath "$DEVICE_ARCHIVE_PATH" \
    SKIP_INSTALL=NO \
    BUILD_LIBRARY_FOR_DISTRIBUTION=YES \
    CODE_SIGNING_ALLOWED=NO \
    ONLY_ACTIVE_ARCH=NO 2>&1 | tee -a "$LOG_FILE"
  local framework_path="${DEVICE_ARCHIVE_PATH}/Products/Library/Frameworks/${PRODUCT_NAME}.framework"
  if [[ ! -d "$framework_path" ]]; then
    error_echo "真机归档中没有找到 ${PRODUCT_NAME}.framework。"
    return 1
  fi
  success_echo "iOS 真机切片归档完成。"
}
# 归档 iOS Simulator Framework 切片。
archive_simulator_framework() {
  note_echo "开始归档 iOS Simulator 切片。"
  xcodebuild archive \
    -workspace "$WORKSPACE_PATH" \
    -scheme "$SCHEME_NAME" \
    -configuration Release \
    -destination "generic/platform=iOS Simulator" \
    -archivePath "$SIMULATOR_ARCHIVE_PATH" \
    SKIP_INSTALL=NO \
    BUILD_LIBRARY_FOR_DISTRIBUTION=YES \
    CODE_SIGNING_ALLOWED=NO \
    ONLY_ACTIVE_ARCH=NO 2>&1 | tee -a "$LOG_FILE"
  local framework_path="${SIMULATOR_ARCHIVE_PATH}/Products/Library/Frameworks/${PRODUCT_NAME}.framework"
  if [[ ! -d "$framework_path" ]]; then
    error_echo "模拟器归档中没有找到 ${PRODUCT_NAME}.framework。"
    return 1
  fi
  success_echo "iOS Simulator 切片归档完成。"
}
# 合并真机与模拟器归档，生成 XCFramework。
create_xcframework() {
  note_echo "开始生成 ${PRODUCT_NAME}.xcframework。"
  xcodebuild -create-xcframework \
    -archive "$DEVICE_ARCHIVE_PATH" \
    -framework "${PRODUCT_NAME}.framework" \
    -archive "$SIMULATOR_ARCHIVE_PATH" \
    -framework "${PRODUCT_NAME}.framework" \
    -output "$XCFRAMEWORK_PATH" 2>&1 | tee -a "$LOG_FILE"
  if [[ ! -d "$XCFRAMEWORK_PATH" ]]; then
    error_echo "XCFramework 未生成：${XCFRAMEWORK_PATH}"
    return 1
  fi
  success_echo "XCFramework 生成完成。"
}
# 验证 Info.plist、二进制架构、Swift 接口和消费者导入。
verify_xcframework() {
  note_echo "开始验证 XCFramework 结构与消费者 Demo。"
  plutil -lint "${XCFRAMEWORK_PATH}/Info.plist" 2>&1 | tee -a "$LOG_FILE"
  local binary_path=""
  while IFS= read -r -d '' binary_path; do
    file "$binary_path" | tee -a "$LOG_FILE"
    xcrun lipo -info "$binary_path" 2>&1 | tee -a "$LOG_FILE"
  done < <(find "$XCFRAMEWORK_PATH" -type f -name "$PRODUCT_NAME" -print0)
  if ! find "$XCFRAMEWORK_PATH" -type f -name '*.swiftinterface' -print -quit |
      grep -q .; then
    error_echo "没有找到 .swiftinterface；请确认 BUILD_LIBRARY_FOR_DISTRIBUTION=YES。"
    return 1
  fi
  SIMULATOR_FRAMEWORK_DIR="$(
    find "$XCFRAMEWORK_PATH" \
      -type d \
      -path '*simulator*' \
      -name "${PRODUCT_NAME}.framework" \
      -print \
      -quit
  )"
  if [[ -z "$SIMULATOR_FRAMEWORK_DIR" ]]; then
    error_echo "没有找到模拟器 Framework 切片。"
    return 1
  fi
  local simulator_sdk=""
  local simulator_arch=""
  simulator_sdk="$(xcrun --sdk iphonesimulator --show-sdk-path)"
  simulator_arch="$(uname -m)"
  xcrun swiftc \
    -typecheck "$CONSUMER_DEMO_PATH" \
    -sdk "$simulator_sdk" \
    -target "${simulator_arch}-apple-ios${DEPLOYMENT_TARGET}-simulator" \
    -F "${SIMULATOR_FRAMEWORK_DIR:h}" 2>&1 | tee -a "$LOG_FILE"
  success_echo "Info.plist、架构、Swift 接口与消费者导入验证通过。"
}
# 压缩 XCFramework 并生成 SHA-256 校验文件。
package_xcframework() {
  note_echo "开始压缩 XCFramework 并生成 SHA-256。"
  ditto -c -k --sequesterRsrc --keepParent "$XCFRAMEWORK_PATH" "$ZIP_PATH"
  shasum -a 256 "$ZIP_PATH" > "$CHECKSUM_PATH"
  success_echo "压缩包与校验文件生成完成。"
}
# 打印最终产物和日志位置。
show_summary() {
  success_echo "JobsTextTools XCFramework 打包完成。"
  info_echo "XCFramework：${XCFRAMEWORK_PATH}"
  info_echo "ZIP：${ZIP_PATH}"
  info_echo "SHA-256：${CHECKSUM_PATH}"
  info_echo "日志：${LOG_FILE}"
}
# 编排脚本确认、环境检查、双平台归档、合并、验证和打包流程。
main() {
  show_script_intro_and_wait # 先展示影响范围并等待回车，避免误触后直接构建。
  initialize_runtime "$@" # 确认后初始化日志与本轮独立输出路径。
  check_environment # 检查 Xcode、workspace、Scheme 和消费者示例。
  prepare_output_directories # 创建带时间戳的构建目录，保留历史产物。
  archive_device_framework # 生成 iOS 真机 Framework 归档。
  archive_simulator_framework # 生成 iOS Simulator Framework 归档。
  create_xcframework # 将两个平台变体组合为 XCFramework。
  verify_xcframework # 验证切片、Swift 接口并编译消费者示例。
  package_xcframework # 生成便于传输的 ZIP 和 SHA-256。
  show_summary # 输出最终产物和日志的准确位置。
}

main "$@"
