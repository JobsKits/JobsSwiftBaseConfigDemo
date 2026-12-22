#!/bin/zsh
# shell: zsh
# 脚本自述：
# - 脚本名称：清理 Unity 缓存。
# - 核心用途：收集 Unity Library 缓存，确认后删除，并可选执行 brew cleanup。
# - 影响范围：Unity 构建缓存和 Homebrew 旧版本包及缓存分别询问，直接回车清理，输入任意字符后回车跳过。
# - 运行提示：先展示内置说明并回车确认；check-only / skip 不执行写入任务。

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
    # Apple 终端支持 ANSI 文字颜色，跳过可能失答并吞掉按键的调色板查询。
    [ "${TERM_PROGRAM:-}" = Apple_Terminal ] && return 0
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
    function withExitColor(value, result, at, size, code, prefix, style) {
      result = ""
      while (match(value, /(退出码|退出状态码|[Ee]xit [Cc]ode|命令返回)[[:space:]:=：为]*-?[0-9]+/)) {
        at = RSTART; size = RLENGTH; code = substr(value, at, size)
        match(code, /-?[0-9]+$/); code = substr(code, RSTART)
        prefix = substr(value, 1, at + size - length(code) - 1)
        style = ""
        if (match(prefix, esc "\\[[0-9;:]*m")) style = substr(prefix, RSTART, RLENGTH)
        result = result prefix esc (code + 0 == 0 ? "[1;32m" : "[1;31m") code esc "[0m" style
        value = substr(value, at + size)
      }
      return result value
    }
    function render(value) {
      if (mode == "display") return withExitColor(value)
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

# 动作切页前清空刚到达的按键，避免左键后排队的回车确认上一页。
config_return_widget() {
  local config_discarded
  local -F config_drain_until=$(( EPOCHREALTIME + 0.5 ))
  while (( EPOCHREALTIME < config_drain_until )); do
    sysread -i "$config_tty_fd" -s 256 -t 0.08 config_discarded || break
  done
  BUFFER=''
  CURSOR=0
  [[ "$config_back_mode" != --stay ]] || return 0
  config_back=1
  zle accept-line
}
# Ctrl+D 结束读取，避免当作空回车。
config_eof_widget() {
  config_eof=1
  zle accept-line
}
# 保留终端行编辑和粘贴；返回码 10 只表示实际返回一页。
read_config_line() {
  local config_back=0 config_eof=0 config_line='' config_status=0
  local config_tty_fd config_modifier config_back_mode="${1:-}" KEYTIMEOUT=50
  REPLY=''
  zmodload zsh/system zsh/datetime || return 1
  exec {config_tty_fd}<> /dev/tty || return 1
  bindkey -N jobs-config emacs
  zle -N jobs-config-return config_return_widget
  for config_modifier in $'\e[D' $'\eOD' $'\e[1D'; do
    bindkey -M jobs-config "$config_modifier" jobs-config-return
  done
  for config_modifier in {2..16}; do
    bindkey -M jobs-config $'\e[1;'"${config_modifier}D" jobs-config-return
  done
  zle -N jobs-config-eof config_eof_widget
  bindkey -M jobs-config '^D' jobs-config-eof
  vared -M jobs-config config_line || config_status=$?
  bindkey -D jobs-config
  zle -D jobs-config-return jobs-config-eof
  exec {config_tty_fd}>&-
  (( config_status == 0 && config_eof == 0 )) || return 1
  (( config_back == 0 )) || return 10
  REPLY="$config_line"
}

SCRIPT_DIR=""
SCRIPT_PATH=""
SCRIPT_BASENAME=""
LOG_FILE=""
ROOT_DIR=""
UNITY_DIR=""
TARGETS=()
typeset -ar UNITY_CACHE_NAMES=(Il2cppBuildCache Bee BuildCache ScriptAssemblies Tundra)

# 同步输出终端与业务日志。
log()            { echo -e "$1" | jobs_prompt_tee "$LOG_FILE"; }
# 输出常规信息。
color_echo()     { log "\033[1;32m$1\033[0m"; }
# 输出环境信息。
info_echo()      { log "\033[1;34mℹ $1\033[0m"; }
# 输出已完成的结果。
success_echo()   { log "\033[1;32m✔ $1\033[0m"; }
# 输出风险和可恢复告警。
warn_echo()      { log "\033[1;33m⚠ $1\033[0m"; }
# 输出温馨提示。
warm_echo()      { log "\033[1;33m$1\033[0m"; }
# 输出业务说明。
note_echo()      { log "\033[1;35m➤ $1\033[0m"; }
# 输出执行错误。
error_echo()     { log "\033[1;31m✖ $1\033[0m"; }
# 输出错误正文。
err_echo()       { log "\033[1;31m$1\033[0m"; }
# 输出诊断信息。
debug_echo()     { log "\033[1;35m🐞 $1\033[0m"; }
# 突出关键路径。
highlight_echo() { log "\033[1;36m🔹 $1\033[0m"; }
# 输出次要信息。
gray_echo()      { log "\033[0;90m$1\033[0m"; }
# 输出流程提示。
bold_echo()      { log "\033[1m$1\033[0m"; }
# 输出下划线提示。
underline_echo() { log "\033[4m$1\033[0m"; }

# 确认前只准备展示路径，兼容同名脚本包及旧的单层目录。
prepare_script_context() {
  SCRIPT_PATH="${${(%):-%x}:A}"
  SCRIPT_DIR="${SCRIPT_PATH:h}"
  SCRIPT_BASENAME="${SCRIPT_PATH:t:r}"
  LOG_FILE="/tmp/${SCRIPT_BASENAME}.log"
  ROOT_DIR="${SCRIPT_DIR:h}"
  [[ "${ROOT_DIR:t}" == ScriptsByPods ]] && ROOT_DIR="${ROOT_DIR:h}"
  [[ "${ROOT_DIR:t}" == Scripts ]] && ROOT_DIR="${ROOT_DIR:h}"
  UNITY_DIR="${ROOT_DIR}/Unity"
}
# 先展示固定内置自述，钩子和跳过 README 标记不代替回车确认。
jobs_intro_text() {
  if [[ -t 1 && -n "${TERM:-}" && "$TERM" != dumb && -z "${NO_COLOR+x}" &&
        "${PLAIN_OUTPUT:-0}" != 1 && "${IS_SOURCETREE_RUNTIME:-0}" != 1 ]]; then
    printf '\033[0;32m%s\033[0m\n' "$@"
  else
    printf '%s\n' "$@"
  fi
}
show_readme_and_wait() {
  prepare_script_context
  {
    printf '%s\n' '======================= 清理 Unity 缓存 ======================='
    printf '%s\n' '用途：列出当前工程的 Unity Library 构建缓存，清理后下次构建会重新生成。'
    printf '%s\n' '影响范围：Unity 缓存和本机 Homebrew 旧版本包及缓存（brew cleanup）分别询问，直接回车清理，输入任意字符后回车跳过。'
    printf '工程根目录：%s\n日志文件：%s\n' "$ROOT_DIR" "$LOG_FILE"
    printf '%s\n' '取消方式：按 Ctrl+C 取消；check-only / skip 不执行写入任务。'
  } | while IFS= read -r line; do jobs_intro_text "$line"; done
  case "${JOBS_POD_INSTALL_INTERACTION:-interactive}" in
    check-only|skip)
      printf '模式：%s，跳过 Unity 缓存清理和 brew cleanup。\n' "$JOBS_POD_INSTALL_INTERACTION"
      exit 0
      ;;
    interactive) ;;
    *)
      printf '%s\n' '无效的 JOBS_POD_INSTALL_INTERACTION；仅支持 interactive、check-only、skip。' >&2
      exit 2
      ;;
  esac
  if [[ ! -t 0 ]]; then
    printf '%s\n' '当前没有可交互输入；请在终端运行，或选择 check-only / skip。' >&2
    exit 1
  fi
  if [[ "${JOBS_POD_CONFIG_PARENT:-}" == 1 ]]; then
    local intro_result
    while true; do
      jobs_prompt_output printf '👉 已了解用途与影响，按回车继续；← 返回上一页配置；Ctrl+C 取消：\n'
      intro_result=0
      read_config_line || intro_result=$?
      if (( intro_result == 10 )); then
        printf 'B' >&9 || exit 1
        exit 75
      fi
      (( intro_result == 0 )) || exit 1
      [[ -z "$REPLY" ]] && break
    done
  else
    jobs_prompt_output printf '👉 已了解用途与影响，按回车继续；按 Ctrl+C 取消：\n'
    while true; do
      read_config_line --stay || exit 1
      [[ -z "$REPLY" ]] && break
      jobs_prompt_output printf '%s' '按回车继续。'
    done
  fi
}
# 回车确认后才配置 Shell 和写入日志。
initialize_runtime() {
  setopt NO_NOMATCH
  : > "$LOG_FILE" || exit 1
}

# 只接受终端实际读到的空行，保留空格并区分 EOF。
confirm_brew_cleanup() {
  local answer=""
  [[ -t 0 ]] || return 1
  jobs_prompt_output printf '%s' '是否顺手执行 brew cleanup 清理 Homebrew 旧版本包和缓存（直接回车清理，输入任意字符后回车跳过）：'
  IFS= read -r answer || return 1
  [[ -z "$answer" ]]
}

# 返回上一页时重新盘点目标，读取失败不能当作空行。
confirm_unity_cache_cleanup() {
  [[ -t 0 ]] || return 1
  jobs_prompt_output printf '➤ 直接回车清理以上 Unity 缓存，输入任意字符后回车跳过，← 返回上一页配置：\n'
  read_config_line || return $?
  [[ -z "$REPLY" ]]
}

# 去掉拖入路径的外层引号。
strip_outer_quotes() {
  local value="$1"
  value="${value%$'\r'}"
  value="${value%$'\n'}"
  value="${value#\"}"
  value="${value%\"}"
  value="${value#\'}"
  value="${value%\'}"
  printf '%s\n' "$value"
}

# 识别当前机器架构。
get_cpu_arch() {
  [[ "$(uname -m)" == "arm64" ]] && echo "arm64" || echo "x86_64"
}

# 复用已有 Homebrew，不触发安装。
find_brew_bin() {
  local checked="${JOBS_POD_CHECKED_BREW:-}"
  if [[ "${JOBS_POD_INSTALL_HOOK:-}" == 1 && "$checked" == /*/bin/brew && -f "$checked" && -x "$checked" ]]; then
    print -r -- "$checked"
  elif command -v brew >/dev/null 2>&1; then
    command -v brew
  elif [[ -x "/opt/homebrew/bin/brew" ]]; then
    echo "/opt/homebrew/bin/brew"
  elif [[ -x "/usr/local/bin/brew" ]]; then
    echo "/usr/local/bin/brew"
  else
    return 1
  fi
}

# 脚本根目录已解析为真实路径，拒绝经软链接转到其它位置的缓存。
is_unity_cache_target() {
  local target_path="$1"
  local cache_name="${target_path:t}"
  [[ -n "$UNITY_DIR" && "$target_path" == "$UNITY_DIR"/* && "${target_path:h:t}" == Library ]] || return 1
  (( ${UNITY_CACHE_NAMES[(Ie)$cache_name]} )) || return 1
  [[ -d "$target_path" && "${target_path:A}" == "$target_path" ]]
}

# 收集默认与子工程的常见 Unity 缓存。
collect_unity_cache_targets() {
  local version_file project_root cache_name target_path
  local -a project_roots=("$UNITY_DIR")

  while IFS= read -r -d '' version_file; do
    project_roots+=("${version_file:h:h}")
  done < <(find "${UNITY_DIR}" -maxdepth 5 -type f -path "*/ProjectSettings/ProjectVersion.txt" -print0 2>/dev/null)

  for project_root in "${(u)project_roots[@]}"; do
    for cache_name in "${UNITY_CACHE_NAMES[@]}"; do
      target_path="$project_root/Library/$cache_name"
      [[ -e "$target_path" || -L "$target_path" ]] || continue
      if is_unity_cache_target "$target_path"; then
        TARGETS+=("$target_path")
      else
        warn_echo "跳过非目录或含符号链接的 Unity 缓存路径：$target_path"
      fi
    done
  done
}

# 展示目标，确认后逐项复核再清理。
delete_unity_cache_targets() {
  local target_path=""
  local deleted=0
  local failed=0

  if [[ ${#TARGETS[@]} -eq 0 ]]; then
    note_echo "未发现需要清理的 Unity 缓存目录。"
    return 0
  fi

  info_echo "以下 Unity 构建缓存可重新生成："
  for target_path in "${TARGETS[@]}"; do
    gray_echo "  - ${target_path}"
  done

  local confirm_result=0
  confirm_unity_cache_cleanup || confirm_result=$?
  (( confirm_result != 10 )) || return 10
  if (( confirm_result != 0 )); then
    note_echo "已跳过 Unity 缓存清理。"
    return 0
  fi

  for target_path in "${TARGETS[@]}"; do
    if ! is_unity_cache_target "$target_path"; then
      warn_echo "缓存路径已变化，跳过：$target_path"
      continue
    fi
    if rm -rf -- "$target_path"; then
      deleted=$((deleted + 1))
      info_echo "已清理：$target_path"
    else
      local rc=$?
      failed=$((failed + 1))
      warn_echo "删除失败：${target_path}，退出码：${rc}。"
    fi
  done

  success_echo "Unity 缓存清理结束：成功 ${deleted} 个，失败 ${failed} 个。"
}

# 保留 Homebrew 清理的独立可选确认。
run_brew_cleanup_if_available() {
  local brew_bin=""

  if ! brew_bin="$(find_brew_bin 2>/dev/null)"; then
    note_echo "未检测到 Homebrew，跳过 brew cleanup。"
    return 0
  fi

  if ! confirm_brew_cleanup; then
    note_echo "已跳过 brew cleanup。"
    return 0
  fi

  "$brew_bin" cleanup || warn_echo "brew cleanup 返回警告/错误，主流程不阻断。"
}

# 执行已确认的缓存清理，并保留 brew cleanup 的独立选择。
run_unity_cache_cleanup() {
  bold_echo "🚀 开始清理 Unity 缓存"
  info_echo "脚本路径：${SCRIPT_PATH}"
  info_echo "工程根目录：${ROOT_DIR}"
  info_echo "Unity 目录：${UNITY_DIR}"
  info_echo "日志文件：${LOG_FILE}"

  if [[ ! -d "$UNITY_DIR" ]]; then
    note_echo "未找到 Unity 目录，跳过。"
    run_brew_cleanup_if_available
    return 0
  fi

  local cleanup_result=0
  while true; do
    TARGETS=()
    collect_unity_cache_targets
    cleanup_result=0
    delete_unity_cache_targets || cleanup_result=$?
    (( cleanup_result == 10 )) || break
    show_readme_and_wait
  done
  run_brew_cleanup_if_available
}
# 编排内置说明、运行时初始化和缓存清理。
main() {
  show_readme_and_wait # 展示内置说明，确认前不写入日志或执行清理。
  initialize_runtime # 用户确认后初始化 Shell 和日志。
  run_unity_cache_cleanup # Unity 与 Homebrew 分别确认。
}

main "$@"
