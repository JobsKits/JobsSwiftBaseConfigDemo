#!/usr/bin/env ruby
# JOBS_TERMINAL_STYLE_GUARD_V1_BEGIN
if $PROGRAM_NAME == __FILE__
  # 直接运行时由 fork 父进程保护配色；子进程继续原文件，不重放 Ruby 参数和预载模块。
  def jobs_terminal_style_bootstrap_v1
    return unless $PROGRAM_NAME == __FILE__
    plain = lambda do
      ENV.update('PLAIN_OUTPUT' => '1', 'NO_COLOR' => '1', 'FORCE_COLOR' => '0',
                 'CLICOLOR' => '0', 'ANSI_COLORS_DISABLED' => '1', 'npm_config_color' => 'false')
    end
    notify = lambda do |message|
      encoding = $stderr.external_encoding || Encoding::UTF_8
      $stderr.write((message + "\n").encode(encoding, invalid: :replace, undef: :replace))
    end
    return unless $stdin.tty? && $stdout.tty?
    return if ENV.key?('NO_COLOR') || ENV['PLAIN_OUTPUT'] == '1' ||
              ENV['IS_SOURCETREE_RUNTIME'] == '1' ||
              ENV.keys.any? { |key| key.match?(/\A(?:SOURCETREE|SOURCE_TREE)/i) }
    return if ['', 'dumb'].include?(ENV.fetch('TERM', ''))
    if File::ALT_SEPARATOR == '\\' || !Process.respond_to?(:fork) ||
       Thread.list.length > 1 || ENV['TMUX'] || ENV['STY']
      plain.call
      return
    end
    tty_name = IO.popen(['tty'], err: File::NULL, &:read).strip
    groups = IO.popen(['ps', '-o', 'pgid=', '-o', 'tpgid=', '-p', Process.pid.to_s], err: File::NULL, &:read).split
    unless tty_name.match?(%r{\A/dev/[A-Za-z0-9_./-]+\z}) && groups.length == 2 &&
           groups.all? { |group| group.match?(/\A\d+\z/) } && groups[0].to_i > 0 && groups[0] == groups[1]
      plain.call
      return
    end
    owner = ENV['JOBS_TERMINAL_STYLE_OWNER']
    if ENV['JOBS_TERMINAL_STYLE_TTY'] == tty_name && owner && owner.match?(/\A\d+\z/)
      begin
        Process.kill(0, owner.to_i)
        return
      rescue Errno::ESRCH, Errno::EPERM
      end
    end
    require 'io/console'
    require 'tmpdir'
    if Thread.list.length > 1
      plain.call
      return
    end
    tty = File.open('/dev/tty', 'r+')
    tty.binmode
    tty.sync = true
    keys = ['10', '11', '12'] + (0..15).map { |index| "4;#{index}" }
    palette = %w[000000 ff5f56 5fd787 ffd75f 5fafff d787ff 5fd7ff eeeeee
                 9e9e9e ff8787 87ffaf ffff87 87bfff ffafff afffff ffffff]
    targets = { '10' => 'ffffff', '11' => '000000', '12' => 'ffffff' }
    palette.each_with_index { |color, index| targets["4;#{index}"] = color }
    query = lambda do |key|
      tty.write("\e]#{key};?\a")
      bytes = ''.b
      deadline = Process.clock_gettime(Process::CLOCK_MONOTONIC) + 0.3
      loop do
        remaining = deadline - Process.clock_gettime(Process::CLOCK_MONOTONIC)
        return nil if remaining <= 0 || !IO.select([tty], nil, nil, remaining)
        piece = tty.read_nonblock(256, exception: false)
        next if piece == :wait_readable
        return nil unless piece && !piece.empty?
        bytes << piece
        return nil if bytes.bytesize > 256 || !bytes.start_with?("\e".b)
        break if bytes.end_with?("\a".b) || bytes.end_with?("\e\\".b)
      end
      match = bytes.match(/\A\e\]#{Regexp.escape(key)};rgb:([0-9a-fA-F]{1,4})\/([0-9a-fA-F]{1,4})\/([0-9a-fA-F]{1,4})(?:\a|\e\\)\z/n)
      return nil unless match
      components = match.captures.map { |hex| (hex.to_i(16) * 65535.0 / (16**hex.length - 1)).round }
      { raw: bytes, rgb: components }
    rescue IOError, SystemCallError
      nil
    end
    snapshot = lambda do
      values = {}
      tty.raw(min: 0, time: 0, intr: true) do
        keys.each do |key|
          value = query.call(key)
          return nil unless value
          values[key] = value
        end
      end
      values
    rescue IOError, SystemCallError, ArgumentError
      nil
    end
    original = snapshot.call
    unless original
      notify.call('终端不支持完整配色保存，或启动时收到其它输入；保留原配色并使用纯文本。')
      tty.close
      plain.call
      return
    end
    directory = Dir.mktmpdir('jobs-terminal-style-')
    recovery = File.join(directory, 'restore.sh')
    original_bytes = keys.map { |key| original.fetch(key).fetch(:raw) }.join
    recovery_source = "#!/bin/sh\n" \
      "[ -t 0 ] && [ \"$(tty)\" = '#{tty_name}' ] || { printf '请在原终端运行恢复入口。\\n' >&2; exit 1; }\n" \
      "printf '本操作会覆盖此终端当前配色。确认恢复脚本启动前的配色，请输入 YES：' >&2\n" \
      "IFS= read -r jobs_restore_choice\n[ \"$jobs_restore_choice\" = YES ] || exit 1\n" \
      "printf '%s\\033[0m' '#{original_bytes}' > /dev/tty\n"
    File.open(recovery, File::WRONLY | File::CREAT | File::EXCL, 0o600) do |file|
      file.binmode
      file.write(recovery_source.b)
    end
    notify.call("本次终端临时使用黑底白字；强退后恢复入口：sh \"#{recovery}\"")
    changed = false
    applied = nil
    # 比较仍生效的本轮颜色，只恢复未被用户另行修改的项。
    cleanup = lambda do
      current = applied && snapshot.call
      unless current
        notify.call("终端配色未能安全自动恢复；确认覆盖当前配色后可运行：sh \"#{recovery}\"")
        return false
      end
      conflicts = []
      restore_bytes = ''.b
      keys.each do |key|
        if current.fetch(key).fetch(:rgb) == applied.fetch(key).fetch(:rgb)
          restore_bytes << original.fetch(key).fetch(:raw)
        else
          conflicts << key
        end
      end
      tty.write(restore_bytes + "\e[0m".b)
      if conflicts.empty?
        File.unlink(recovery)
        Dir.rmdir(directory)
        true
      else
        notify.call("检测到运行期间的配色变更，已保留这些项：#{conflicts.join(' ')}")
        notify.call("确认要覆盖后续改色时才使用恢复入口：sh \"#{recovery}\"")
        false
      end
    rescue IOError, SystemCallError
      notify.call("终端配色未能安全自动恢复；确认覆盖当前配色后可运行：sh \"#{recovery}\"")
      false
    end
    child_pid = nil
    guardian = false
    interrupted = nil
    previous_signals = {}
    %w[INT TERM HUP].each do |name|
      previous_signals[name] = Signal.trap(name) do
        interrupted = name
        if child_pid && name != 'INT'
          begin
            Process.kill(name, child_pid)
          rescue Errno::ESRCH
          end
        end
      end
    end
    begin
      changed = true
      tty.write(targets.map { |key, color| "\e]#{key};##{color}\a" }.join + "\e[0m")
      applied = snapshot.call
      unless applied
        notify.call('无法核实本次临时配色，已停止启动业务。')
        raise SystemExit, 1
      end
      desired = targets.all? do |key, hex|
        rgb = hex.scan(/../).map { |component| component.to_i(16) * 257 }
        applied.fetch(key).fetch(:rgb).zip(rgb).all? { |actual, expected| (actual - expected).abs <= 255 }
      end
      unless desired
        notify.call('终端未接受本次配色，恢复后使用纯文本。')
        restored = cleanup.call
        changed = false
        raise SystemExit, 1 unless restored
        plain.call
        return
      end
      if interrupted
        raise SystemExit, 128 + Signal.list.fetch(interrupted)
      end
      if Thread.list.length > 1
        restored = cleanup.call
        changed = false
        raise SystemExit, 1 unless restored
        plain.call
        return
      end
      $stdout.flush
      $stderr.flush
      begin
        child_pid = Process.fork
      rescue NotImplementedError, SystemCallError
        restored = cleanup.call
        changed = false
        raise SystemExit, 1 unless restored
        plain.call
        return
      end
      unless child_pid
        changed = false
        ENV['JOBS_TERMINAL_STYLE_TTY'] = tty_name
        ENV['JOBS_TERMINAL_STYLE_OWNER'] = Process.ppid.to_s
        raise SystemExit, 128 + Signal.list.fetch(interrupted) if interrupted
        return
      end
      guardian = true
      result = nil
      loop do
        begin
          _, result = Process.wait2(child_pid)
          break
        rescue Interrupt, Errno::EINTR
        end
      end
      status_code = result.exitstatus || 128 + result.termsig
      %w[INT TERM HUP].each { |name| Signal.trap(name, 'IGNORE') }
      restored = cleanup.call
      changed = false
      status_code = 1 if !restored && status_code.zero?
      tty.close
      Process.exit!(status_code)
    ensure
      if changed
        %w[INT TERM HUP].each { |name| Signal.trap(name, 'IGNORE') }
        cleanup.call
      end
      previous_signals.each { |name, handler| Signal.trap(name, handler) } unless guardian
      tty.close unless tty.closed?
    end
  rescue IOError, SystemCallError, LoadError => error
    if guardian
      notify.call("终端保护监督进程异常：#{error.message}")
      Process.exit!(1)
    end
    raise SystemExit, 1 if changed
    notify.call("终端保护不可用，使用纯文本：#{error.message}")
    plain.call
  end
  jobs_terminal_style_bootstrap_v1

end
# JOBS_TERMINAL_STYLE_GUARD_V1_END

require 'fileutils'
require 'open3'
require 'pty'
require 'rbconfig'
require 'timeout'
require 'tmpdir'

# 用途：验证 Flutter / Unity 辅助脚本与 SPM 门禁的确认、跳过、EOF、自动模式及失败退出传播。
# 运行：在本文件目录执行 ruby ./interaction_regression.rb --run；需要所属工程的完整脚本目录。
# 边界：提取真实入口，业务函数和 Swift 命令换为临时替身；不执行真实安装、清理、Flutter 或 SPM 业务。

abort '用法：ruby interaction_regression.rb --run（只运行隔离夹具）' unless ARGV == ['--run']

scripts_root = File.expand_path('../../..', __dir__)
scripts = {
  '【MacOS】配置Flutter环境.sh' => 'run_flutter_environment_setup',
  '【MacOS】拉取Flutter侧三方资源.sh' => 'run_flutter_resource_pull',
  '【MacOS】清理Unity缓存.sh' => 'run_unity_cache_cleanup',
  '【MacOS】解压Unity大资源.sh' => 'run_unity_resource_unpack',
  'SPM验证' => 'run_package_validation'
}
total = 0

# 真实 TTY 分支使用伪终端；等待确认提示后才送入回车或 EOF。
def run_with_terminal(environment, driver, answer, prompt: '按回车继续', timeout: 8)
  output = +''.b
  result = nil
  PTY.spawn(environment, '/bin/zsh', '-f', driver) do |reader, writer, pid|
    begin
      Timeout.timeout(timeout) do
        until output.include?(prompt.b)
          output << reader.readpartial(4096)
        end
        writer.write(answer)
        writer.flush
        begin
          loop { output << reader.readpartial(4096) }
        rescue Errno::EIO, EOFError
          # macOS 的 PTY 在子进程退出时用 EIO 表示读取完成。
        end
        _, result = Process.wait2(pid)
      end
    rescue Timeout::Error
      Process.kill('TERM', pid) rescue nil
      Process.wait(pid) rescue nil
        raise "伪终端未按预期结束：#{output.force_encoding(Encoding::UTF_8).scrub}"
    ensure
      reader.close rescue nil
      writer.close rescue nil
    end
  end
  [output.force_encoding(Encoding::UTF_8), result.exitstatus]
end

Dir.mktmpdir('jobs-pod-script-interaction-') do |fixture_root|
  # 用名字为 pod 的临时 Ruby 程序模拟直连终端，禁止调用实际 CocoaPods。
  renderer = File.join(scripts_root, 'jobs_pod_output.rb', 'jobs_pod_output.rb')
  fake_pod = File.join(fixture_root, 'pod')
  File.write(fake_pod, <<~'POD')
    require ENV.fetch('TEST_RENDERER')
    JobsPodOutput.attach!
    puts '[2026-12-16 08:46:45] ✔ 本次 source：测试源'
    puts '退出码：0；退出码：37。'
    puts "\e[33m⚠ 警告退出码：17。\e[0m"
    puts '⚠ 候选：https://example.test/sdk.git；网络：proxy socks5h://127.0.0.1:7990。'
    print '👉 按回车继续：'
    abort '缺少输入' unless STDIN.gets
    if ENV['TEST_CASE'] == 'ok'
      print '◒  Cloning repository…◐  Cloning repository….'
      sleep 1.2
      puts '◇  Repository cloned'
      puts '│  ✓ jobs-swift (copied)'
    else
      puts '➤ 已跳过 Flutter stable 更新。'
      exit 37 if ENV['TEST_CASE'] == 'error'
    end
  POD
  driver = File.join(fixture_root, 'pod_output.zsh')
  File.write(driver, 'exec "$TEST_RUBY" "$TEST_POD" "$TEST_VERB"')
  %w[ok skip error].each do |mode|
    verb = mode == 'ok' ? 'install' : 'update'
    env = {
      'TEST_RENDERER' => renderer, 'TEST_RUBY' => RbConfig.ruby, 'TEST_POD' => fake_pod,
      'TEST_CASE' => mode, 'TEST_VERB' => verb, 'TERM' => 'xterm-256color',
      'NO_COLOR' => nil, 'PLAIN_OUTPUT' => nil, 'IS_SOURCETREE_RUNTIME' => nil,
      'JOBS_POD_OUTER_SUMMARY' => nil
    }
    ENV.keys.grep(/\A(?:SOURCETREE|SOURCE_TREE)/i).each { |key| env[key] = nil }
    output, status = run_with_terminal(env, driver, "\n", prompt: '👉 按回车继续：')
    unless output.include?("\e[32;4mhttps://example.test/sdk.git\e[0m\e[1;33m；网络：proxy \e[32;4msocks5h://127.0.0.1:7990\e[0m\e[1;33m。")
      raise "Pod 候选地址或警告样式异常：#{output.inspect}"
    end
    color, code = { 'ok' => [32, 0], 'skip' => [33, 0], 'error' => [31, 37] }.fetch(mode)
    raise "退出码异常：#{status}" unless status == code
    raise '普通行退出码漏色' unless output.include?("退出码：\e[1;32m0\e[0m；退出码：\e[1;31m37\e[0m。")
    raise '警告行退出码或复色异常' unless output.include?("警告退出码：\e[1;31m17\e[0m\e[33m。")
    tone = code.zero? ? 32 : 31
    raise '最终退出码漏色' unless output.include?("退出码：\e[1;#{tone}m#{code}\e[0m")
    prefix = "\e[1;#{color}m[#{mode.upcase}] pod #{verb} "
    raise "结论重复或颜色错误：#{output}" unless output.include?(prefix) && output.scan(/\[(?:OK|SKIP|ERROR)\] pod /).length == 1
    if mode == 'ok'
      frames = output.scan(/Cloning repository(\.+) \d+s ([|\/\\-])/)
      raise '克隆进度未刷新' unless frames.map(&:first).uniq == %w[. .. ...] && frames.map(&:last).uniq.length == 4
      raise '安装成功行未标绿' unless output.include?("\e[1;32m│  ✓ jobs-swift (copied)\e[0m")
    end
    total += 1
    puts "通过 #{total}：终端提示与结论 / #{mode}"
  end

  # 重放没有安装前置报告的更新流程。只在临时空目录选择目标，不接触真实 Unity 资源。
  merge_name = '【MacOS】🧩子卷➤合而为一源文件.command'
  merge_source = File.expand_path("../../Unity/xcode_effectTest/Libraries/#{merge_name}", scripts_root)
  if File.file?(merge_source)
    merge = File.read(merge_source)
    raise '合并脚本日志无法隔离' unless merge.sub!(/^LOG_FILE=.*$/, 'LOG_FILE="$TMPDIR/merge.log"')
    script = File.join(fixture_root, merge_name)
    File.write(script, merge)
    [true, false].each do |hook|
      env = { 'TMPDIR' => fixture_root, 'HOME' => fixture_root, 'NO_COLOR' => '1',
              'JOBS_AUTO_MERGE' => '0', 'JOBS_POD_INSTALL_HOOK' => hook ? '1' : nil,
              'JOBS_POD_CHECKED_BREW' => nil, 'BASH_ENV' => nil }
      output, status = Open3.capture2e(env, '/bin/bash', script, stdin_data: "\n\n\n", chdir: fixture_root)
      unless status.success? && output.include?('使用脚本所在目录') && output.include?('是否进行环境自检') == !hook
        raise "Unity 合并环境自检范围异常：#{output}"
      end
      total += 1
      puts "通过 #{total}：Unity 分卷合并 / #{hook ? 'Pod 挂载' : '独立运行'}"
    end
  end

  scripts.each do |name, business|
    source_path = if name == 'SPM验证'
      File.join(scripts_root, '..', '【MacOS】🧠编译通过方可集成进SPM.command', '【MacOS】🧠编译通过方可集成进SPM.command')
    else
      File.join(scripts_root, name, name)
    end
    source = File.read(source_path)
    raise "主入口数量异常：#{name}" unless source.scan(/^main "\$@"$/).length == 1
    definitions = source.sub(/^main "\$@"\s*\z/, '')
    category = name == 'SPM验证' ? 'Scripts' : 'Scripts/ScriptsByPods'
    package = File.join(fixture_root, category, name)
    FileUtils.mkdir_p(package)
    driver = File.join(package, name)
    File.write(driver, definitions + <<~'STUBS' + "\nmain \"$@\"\n")
      # 假初始化及假业务仅在隔离目录记录是否越过确认门禁。
      initialize_runtime() { print -r -- initialized > "$TEST_INIT_MARKER"; }
      run_flutter_environment_setup() { print -r -- business > "$TEST_BUSINESS_MARKER"; }
      run_flutter_resource_pull() { print -r -- business > "$TEST_BUSINESS_MARKER"; }
      run_unity_cache_cleanup() { print -r -- business > "$TEST_BUSINESS_MARKER"; }
      run_unity_resource_unpack() { print -r -- business > "$TEST_BUSINESS_MARKER"; }
      run_package_validation() { print -r -- business > "$TEST_BUSINESS_MARKER"; }
    STUBS
    # 两个独立入口在确认处将 EOF 视作取消。其余入口将 EOF 视作输入失败。
    eof_status = ['【MacOS】拉取Flutter侧三方资源.sh', '【MacOS】解压Unity大资源.sh'].include?(name) ? 130 : 1
    cases = [
      ['无TTY', {}, nil, 1, false],
      ['旧HOOK/SKIP标记无TTY', {'JOBS_POD_INSTALL_HOOK' => '1', 'JOBS_SKIP_README' => '1'}, nil, 1, false],
      ['check-only', {'JOBS_POD_INSTALL_INTERACTION' => 'check-only'}, nil, 0, false],
      ['skip', {'JOBS_POD_INSTALL_INTERACTION' => 'skip'}, nil, 0, false],
      ['无效模式', {'JOBS_POD_INSTALL_INTERACTION' => 'invalid'}, nil, 2, false],
      ['TTY回车', {}, "\n", 0, true],
      ['TTY EOF', {}, "\x04", eof_status, false],
      ['旧标记仍需TTY确认', {'JOBS_POD_INSTALL_HOOK' => '1', 'JOBS_SKIP_README' => '1'}, "\x04", eof_status, false]
    ]
    if ['【MacOS】配置Flutter环境.sh', '【MacOS】拉取Flutter侧三方资源.sh'].include?(name)
      cases += [
        ['显式非交互自动配置', {'JOBS_FLUTTER_AUTO_SETUP' => '1'}, nil, 0, true],
        ['check-only优先于显式自动配置', {'JOBS_FLUTTER_AUTO_SETUP' => '1', 'JOBS_POD_INSTALL_INTERACTION' => 'check-only'}, nil, 0, false],
        ['skip优先于显式自动配置', {'JOBS_FLUTTER_AUTO_SETUP' => '1', 'JOBS_POD_INSTALL_INTERACTION' => 'skip'}, nil, 0, false],
        ['自动配置不绕过无效模式', {'JOBS_FLUTTER_AUTO_SETUP' => '1', 'JOBS_POD_INSTALL_INTERACTION' => 'invalid'}, nil, 2, false],
        ['自动配置只接受精确1', {'JOBS_FLUTTER_AUTO_SETUP' => 'true'}, nil, 1, false]
      ]
    end
    if name == '【MacOS】拉取Flutter侧三方资源.sh'
      cases += [
        ['自动配置仍需TTY确认', {'JOBS_FLUTTER_AUTO_SETUP' => '1'}, "\x04", eof_status, false],
        ['自动配置TTY回车', {'JOBS_FLUTTER_AUTO_SETUP' => '1'}, "\n", 0, true]
      ]
    end
    cases.each do |label, additions, terminal_answer, expected_status, expected_business|
      init_marker = File.join(fixture_root, 'initialized')
      business_marker = File.join(fixture_root, 'business')
      FileUtils.rm_f([init_marker, business_marker])
      environment = {
        'JOBS_POD_INSTALL_INTERACTION' => nil, 'JOBS_POD_INSTALL_HOOK' => nil,
        'JOBS_SKIP_README' => nil, 'JOBS_FLUTTER_AUTO_SETUP' => nil,
        'NO_COLOR' => '1', 'TEST_INIT_MARKER' => init_marker,
        'TEST_BUSINESS_MARKER' => business_marker
      }.merge(additions)
      if terminal_answer
        output, status = run_with_terminal(environment, driver, terminal_answer)
      else
        output, process = Open3.capture2e(environment, '/bin/zsh', '-f', driver, stdin_data: '')
        status = process.exitstatus
      end
      unless status == expected_status && File.exist?(init_marker) == expected_business &&
          File.exist?(business_marker) == expected_business
        raise "#{name} #{label} 失败：status=#{status}\n#{output}"
      end
      total += 1
      puts "通过 #{total}：#{name} / #{label}"
    end

    if name == '【MacOS】清理Unity缓存.sh'
      # 在临时工程中验证真实的目标收集与确认，用替身记录清理请求。
      project = File.realpath(fixture_root)
      cache = File.join(project, 'Unity', 'Library', 'Bee')
      nested = File.join(project, 'Unity', '子 工程')
      nested_cache = File.join(nested, 'Library', 'Tundra')
      intermediates = File.join(project, '.DerivedDataUnity', 'Build', 'Intermediates')
      settings = File.join(nested, 'ProjectSettings')
      FileUtils.mkdir_p([cache, nested_cache, settings, intermediates])
      File.write(File.join(settings, 'ProjectVersion.txt'), '')
      File.symlink(intermediates, File.join(project, 'Unity', 'Library', 'BuildCache'))
      File.write(driver, definitions + <<~'UNITY')
        rm() { print -r -- "${@[-1]}" >> "$TRACE"; }
        prepare_script_context
        LOG_FILE="$TRACE.log"
        collect_unity_cache_targets
        delete_unity_cache_targets
      UNITY
      # 仅提取 Podfile 的清理函数，不加载 CocoaPods 或其它工程钩子。
      podfile = File.read(File.join(scripts_root, '..', '..', 'Podfile'))
      cleanup = podfile[/^def jobs_clean_unity_build_artifacts!\(ios_dir\).*?^end$/m] or raise '缺少 Unity 中间缓存清理函数'
      read_choice = podfile[/^def jobs_read_pod_choice\(question\).*?^end$/m] or raise '缺少 Podfile 提示函数'
      # Xcode 与终端脚本都可能经管道捕获输出。看见问题后才发送按键。
      pod_driver = File.join(project, 'unity.rb')
      File.write(pod_driver, read_choice + "\n" + cleanup + "\n" + <<~'POD')
        module FileUtils
          def self.rm_r(path)
            File.open(ENV.fetch('TRACE'), 'a') { |file| file.puts(path) }
          end
        end
        def jobs_confirm_pod_install_scripts?
          STDIN.tty?
        end
        jobs_clean_unity_build_artifacts!(__dir__)
      POD
      pod_launcher = File.join(project, 'pod.sh')
      File.write(pod_launcher, 'setopt pipefail; "$TEST_RUBY" "$POD_DRIVER" 2>&1 | /bin/cat')
      choice_driver = File.join(project, "choice.rb")
      {
        'jobs_confirm_pod_install_scripts?' => ['继续 Flutter / Unity 辅助流程', "\n"],
        'jobs_confirm_spm_validation?' => ['跳过 SPM 验证', "y\n"]
      }.each do |method, (question, confirm)|
        choice = podfile[/^def #{Regexp.escape(method)}$.*?^end$/m] or raise "缺少 #{method}"
        File.write(choice_driver, [read_choice, choice, 'def jobs_interactive_auxiliary_scripts?; true; end',
                                "puts #{method} ? 'confirmed' : 'skipped'"].join("\n"))
        env = { 'TEST_RUBY' => RbConfig.ruby, 'POD_DRIVER' => choice_driver }
        ["\n", "y\n", "\x04"].each do |key|
          output, status = run_with_terminal(env, pod_launcher, key, prompt: question)
          result = key == confirm ? 'confirmed' : 'skipped'
          raise "#{method} 返回异常：#{output}" unless status == 0 && output.include?(result)
          total += 1
        end
      end
      trace = File.join(project, 'cleanup.trace')
      env = { 'NO_COLOR' => '1', 'TRACE' => trace, 'TEST_RUBY' => RbConfig.ruby,
              'POD_DRIVER' => pod_driver, 'JOBS_POD_INSTALL_PURE' => nil }
      [
        [driver, '直接回车清理以上 Unity 缓存', [cache, nested_cache]],
        [pod_launcher, '直接回车清理 Unity 编译中间缓存', [intermediates]]
      ].each do |entry, prompt, targets|
        ["\n", "x\n", "YES\n", " \n", "\x04", nil].each do |answer|
          File.write(trace, '')
          if answer
            output, status = run_with_terminal(env, entry, answer, prompt: prompt)
          else
            output, process = Open3.capture2e(env, '/bin/zsh', '-f', entry, stdin_data: "\n")
            status = process.exitstatus
          end
          calls = File.readlines(trace, chomp: true)
          unless status == 0 && calls == (answer == "\n" ? targets : [])
            raise "#{prompt} / #{answer.inspect} 失败：status=#{status}, calls=#{calls.inspect}\n#{output}"
          end
          total += 1
          puts "通过 #{total}：#{prompt} / #{answer.inspect}"
        end
      end

      # 单独验证 Homebrew 提示，不查找本机 brew。
      File.write(driver, definitions + <<~'BREW')
        find_brew_bin() { print -r -- fake_brew; }
        fake_brew() { print -r -- "$*" >> "$TRACE"; }
        LOG_FILE="$TRACE.log"
        run_brew_cleanup_if_available
      BREW
      prompt = '是否顺手执行 brew cleanup 清理 Homebrew 旧版本包和缓存（直接回车清理，输入任意字符后回车跳过）'
      trace = File.join(fixture_root, 'brew.trace')
      env = { 'NO_COLOR' => '1', 'TRACE' => trace }
      [
        ['回车清理一次', "\n", ['cleanup']],
        ['输入字符跳过', "x\n", []],
        ['YES 跳过', "YES\n", []],
        ['空格跳过', " \n", []],
        ['EOF 跳过', "\x04", []],
        ['管道空行跳过', nil, []]
      ].each do |label, answer, expected_calls|
        File.write(trace, '')
        if answer
          output, status = run_with_terminal(env, driver, answer, prompt: prompt)
        else
          output, process = Open3.capture2e(env, '/bin/zsh', '-f', driver, stdin_data: "\n")
          status = process.exitstatus
        end
        calls = File.readlines(trace, chomp: true)
        unless status == 0 && calls == expected_calls && output.include?('已跳过 brew cleanup') == expected_calls.empty?
          raise "brew cleanup #{label} 失败：status=#{status}, calls=#{calls.inspect}\n#{output}"
        end
        total += 1
        puts "通过 #{total}：brew cleanup / #{label}"
      end
    end

    next unless name == '【MacOS】配置Flutter环境.sh'

    # 先等收到无换行的进度再回车，验证显示管道不阻塞，也不覆盖子命令的错误码。
    copy = File.join(File.dirname(package), 'jobs_pod_output.rb', 'jobs_pod_output.rb')
    FileUtils.mkdir_p(File.dirname(copy))
    FileUtils.cp(renderer, copy)
    File.write(driver, definitions + <<~'OUTPUT')
      prepare_script_context
      LOG_FILE="$TEST_SDK_LOG"
      fixture_sdk() {
        printf 'SDK 进度 10%%\r'
        IFS= read -r reply || return 2
        printf '\033[1;33m源：https://example.test/sdk(v1)；代理：http://127.0.0.1:7990。\033[0m\n' >&2
        return 37
      }
      jobs_swift_flutter_command fixture_sdk
    OUTPUT
    %w[tty no_color pipe].each do |mode|
      log = File.join(fixture_root, "sdk-#{mode}.log")
      env = {
        'TEST_SDK_LOG' => log, 'TERM' => 'xterm-256color', 'JOBS_TERMINAL_STYLE_REEXEC' => driver,
        'NO_COLOR' => mode == 'no_color' ? '' : nil, 'PLAIN_OUTPUT' => nil, 'IS_SOURCETREE_RUNTIME' => nil
      }
      ENV.keys.grep(/\A(?:SOURCETREE|SOURCE_TREE)/i).each { |key| env[key] = nil }
      if mode == 'pipe'
        output, process = Open3.capture2e(env, '/bin/zsh', '-f', driver, stdin_data: "\n")
        status = process.exitstatus
      else
        output, status = run_with_terminal(env, driver, "\n", prompt: 'SDK 进度 10%')
      end
      raise "SDK 命令退出码被覆盖：#{status}" unless status == 37
      plain = "源：https://example.test/sdk(v1)；代理：http://127.0.0.1:7990。"
      raise 'SDK 日志含控制码或丢失进度' unless File.read(log) == "SDK 进度 10%\r#{plain}\n"
      if mode == 'tty'
        expected = "\e[32;4mhttps://example.test/sdk(v1)\e[0m\e[1;33m；代理：\e[32;4mhttp://127.0.0.1:7990\e[0m\e[1;33m。"
        raise "SDK 地址样式异常：#{output.inspect}" unless output.include?(expected)
      elsif output.include?("\e") || !output.include?(plain)
        raise "纯文本输出异常：#{output.inspect}"
      end
      total += 1
      puts "通过 #{total}：Flutter SDK 输出 / #{mode}"
    end

    # 使用本地空仓和假命令，实际执行 stable 提示、分支检查、升级及绑定顺序。
    fvm_home = File.join(fixture_root, '测试 FVM 路径')
    sdk = File.join(fvm_home, 'versions', 'stable')
    # 模拟 Homebrew 的 flutter 排在 FVM 之前，default 原先指向另一个 SDK。
    other = File.join(fvm_home, 'versions', 'other')
    FileUtils.mkdir_p(File.join(other, 'bin'))
    File.symlink(other, File.join(fvm_home, 'default'))
    FileUtils.touch(File.join(other, 'bin', 'flutter'))
    FileUtils.chmod(0755, File.join(other, 'bin', 'flutter'))
    FileUtils.mkdir_p(File.join(sdk, 'bin'))
    git_env = { 'GIT_DIR' => nil, 'GIT_WORK_TREE' => nil, 'GIT_COMMON_DIR' => nil }
    system(git_env, '/usr/bin/git', 'init', '-q', '-b', 'stable', sdk, exception: true)
    system(git_env, '/usr/bin/git', '-C', sdk, 'config', '--local', 'branch.stable.merge', 'refs/heads/stable', exception: true)
    flutter = File.join(sdk, 'bin', 'flutter')
    File.write(flutter, <<~'SH')
      #!/bin/sh
      echo "$*" >> "$TRACE"
      if [ "$1" = upgrade ]; then exit "$UPGRADE_STATUS"; fi
      if [ "$1" = global ]; then
        [ "${PATH%%:*}" = "$FVM_HOME/default/bin" ] || exit 81
        [ "$BAD_LINK" = 1 ] || /bin/ln -sfn "$FVM_HOME/versions/stable" "$FVM_HOME/default"
      fi
    SH
    FileUtils.chmod(0755, flutter)
    File.write(driver, definitions + <<~'STABLE')
      detect_fvm_home_and_flutter_bin() { FLUTTER_BIN="$FAKE_FLUTTER"; FVM_BIN="$FAKE_FLUTTER"; }
      jobs_swift_flutter_sdk_run() { shift 4; "$@"; }
      jobs_flutter_upgrade() { shift 4; "$@"; }
      LOG_FILE="$TRACE.log"
      ensure_flutter_stable
    STABLE
    [
      ['回车更新并绑定', "\n", 0, ['--version', 'upgrade', 'global stable']],
      ['输入字符跳过', "x\n", 0, ['--version']],
      ['空格跳过', " \n", 0, ['--version']],
      ['EOF 不更新', "\x04", 0, ['--version']],
      ['非交互不更新已有 SDK', nil, 0, ['--version']],
      ['升级失败不绑定', "\n", 17, ['--version', 'upgrade']],
      ['绑定未切换 SDK', "\n", 1, ['--version', 'upgrade', 'global stable']]
    ].each do |label, answer, expected_status, expected_calls|
      File.unlink(File.join(fvm_home, 'default'))
      File.symlink(other, File.join(fvm_home, 'default'))
      trace = File.join(fixture_root, 'stable.trace')
      File.write(trace, '')
      env = {
        'NO_COLOR' => '1', 'FAKE_FLUTTER' => flutter, 'TRACE' => trace,
        'PATH' => "#{other}/bin:/usr/bin:/bin:/usr/sbin:/sbin", 'FVM_HOME' => fvm_home,
        'BAD_LINK' => label == '绑定未切换 SDK' ? '1' : '0',
        'UPGRADE_STATUS' => expected_status == 17 ? '17' : '0', 'JOBS_FLUTTER_AUTO_SETUP' => answer ? nil : '1'
      }
      if answer
        output, status = run_with_terminal(env, driver, answer, prompt: '输入任意字符后回车跳过', timeout: 30)
      else
        output, process = Open3.capture2e(env, '/bin/zsh', '-f', driver, stdin_data: "\n")
        status = process.exitstatus
      end
      calls = File.readlines(trace, chomp: true)
      unless status == expected_status && calls == expected_calls
        raise "stable #{label} 失败：status=#{status}, calls=#{calls.inspect}\n#{output}"
      end
      total += 1
      puts "通过 #{total}：Flutter stable / #{label}"
    end
  end

  # 运行完整 SPM 入口但把 swift 替换为本地假命令，验证 tee 不吞掉失败。
  spm_root = File.join(fixture_root, 'spm full flow')
  fake_bin = File.join(spm_root, 'bin')
  runtime = File.join(spm_root, 'runtime')
  fixture_package = File.join(spm_root, 'JobsBySwiftPackageManager', 'FixturePackage')
  FileUtils.mkdir_p([fixture_package, fake_bin, runtime])
  File.write(File.join(fixture_package, 'Package.swift'), '// fixture only')
  fake_swift = File.join(fake_bin, 'swift')
  File.write(fake_swift, <<~'SWIFT')
    #!/bin/sh
    printf '%s\n' "$*" >> "$TEST_SWIFT_TRACE"
    case "$*" in
      --version) printf '%s\n' 'Swift fixture'; exit 0 ;;
      'package dump-package') printf '%s\n' '{"products":[{"name" : "JobsSPMDemoClient"}]}'; exit 0 ;;
    esac
    case "$TEST_SWIFT_FAIL:$*" in
      'resolve:package resolve'|'build:build'|'test:test'|'client:run JobsSPMDemoClient'|'reset:package reset')
        printf '%s\n' 'fixture Swift command failed' >&2
        exit 17
        ;;
    esac
    exit 0
  SWIFT
  FileUtils.chmod(0755, fake_swift)
  spm_source = File.read(File.join(scripts_root, '..', '【MacOS】🧠编译通过方可集成进SPM.command', '【MacOS】🧠编译通过方可集成进SPM.command'))
  spm_driver = File.join(spm_root, 'Scripts', '【MacOS】🧠编译通过方可集成进SPM.command', '【MacOS】🧠编译通过方可集成进SPM.command')
  FileUtils.mkdir_p(File.dirname(spm_driver))
  File.write(spm_driver, spm_source.sub('LOG_FILE="/tmp/${SCRIPT_BASENAME}.log"', 'LOG_FILE="${TMPDIR%/}/${SCRIPT_BASENAME}.log"'))
  %w[success resolve build test client reset].each do |stage|
    trace = File.join(runtime, "#{stage}.trace")
    environment = {
      'PATH' => "#{fake_bin}:/usr/bin:/bin:/usr/sbin:/sbin",
      'TMPDIR' => runtime, 'NO_COLOR' => '1',
      'JOBS_POD_INSTALL_INTERACTION' => 'interactive',
      'JOBS_SKIP_README' => '1', 'JOBS_POD_INSTALL_HOOK' => '1',
      'TEST_SWIFT_TRACE' => trace, 'TEST_SWIFT_FAIL' => stage,
      'DO_RESET' => stage == 'reset' ? '1' : '0', 'RUN_CLIENT' => '1'
    }
    output, status = run_with_terminal(environment, spm_driver, "\n")
    raise "SPM #{stage} 退出状态不符：#{status}\n#{output}" unless status == (stage == 'success' ? 0 : 1)
    calls = File.read(trace)
    raise 'SPM 成功分支没有验证 Client' if stage == 'success' && !calls.include?('run JobsSPMDemoClient')
    raise 'SPM 构建失败后仍运行测试' if stage == 'build' && calls.lines.include?("test\n")
    total += 1
    puts "通过 #{total}：SPM完整业务假命令 / #{stage}"
  end
end
puts "入口隔离回归完成：#{total} 项通过；未运行真实业务。"
