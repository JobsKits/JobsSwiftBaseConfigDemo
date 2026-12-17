# frozen_string_literal: true

require 'digest'
require 'open3'
require 'tmpdir'

# 在依赖解析前同步执行辅助任务，保留终端输入及 CocoaPods 原始结果。
module JobsPodInstallOfflineGuard
  POST_SCRIPTS_CHECK_ONLY_ENV = 'JOBS_POD_INSTALL_POST_SCRIPTS_CHECK_ONLY'
  TRUTHY_VALUES = %w[1 true yes y on].freeze

  module_function

  # 只处理真实的 pod install，不影响 pod update / pod ipc 等其它 CocoaPods 命令。
  def pod_install_command?
    File.basename($PROGRAM_NAME) == 'pod' && ARGV.find { |argument| !argument.start_with?('-') } == 'install'
  end

  # 统一输出到 CocoaPods UI；独立 Ruby 环境下降级为标准输出。
  def log(message)
    if defined?(Pod::UI)
      Pod::UI.puts(message)
    else
      puts(message)
    end
  end

  # 定位与 post_integrate 共用的脚本入口。
  def post_scripts_path(project_root)
    script_name = '【MacOS】📦Pod Install离线保护.command'
    File.join(project_root, 'Scripts/ScriptsByPods', script_name, script_name)
  end

  # 为不同工程使用独立日志，避免 iOS 多工程同时安装时互相覆盖。
  def preflight_log_path(project_root)
    project_id = Digest::SHA256.hexdigest(project_root)[0, 12]
    File.join(Dir.tmpdir, "jobs-pod-install-preflight-#{project_id}.log")
  end

  # 只接受明确的只读模式；无终端时不得默认授权辅助写操作。
  def interaction_mode
    mode = ENV.fetch('JOBS_POD_INSTALL_INTERACTION', 'interactive').strip.downcase
    return mode if mode == 'skip'
    return 'check-only' if TRUTHY_VALUES.include?(ENV.fetch(POST_SCRIPTS_CHECK_ONLY_ENV, '').strip.downcase)

    mode
  end

  # 两阶段共用跳过规则，避免纯净模式仍偷偷生成前置报告。
  def skip_scripts?
    %w[JOBS_POD_INSTALL_PURE JOBS_POD_INSTALL_SKIP_EXTERNAL_SCRIPTS].any? do |key|
      TRUTHY_VALUES.include?(ENV.fetch(key, '').strip.downcase)
    end
  end

  # 前置任务继承真实键盘输入，不后台运行或强制离线。
  def start_preflight!(project_root)
    return if skip_scripts? || interaction_mode == 'skip'
    unless %w[interactive check-only].include?(interaction_mode)
      log('[PodInstallOfflineGuard] ⚠️ 无效交互模式，跳过辅助任务。')
      return
    end
    if interaction_mode == 'interactive' && !STDIN.tty?
      log('[PodInstallOfflineGuard] 当前无可交互终端，跳过辅助任务；请在终端运行，或显式设置 JOBS_POD_INSTALL_INTERACTION=check-only。')
      return
    end

    script_path = post_scripts_path(project_root)
    unless File.file?(script_path)
      log("[PodInstallOfflineGuard] ⚠️ 本地前置脚本不存在，继续 pod install：#{script_path}")
      return
    end

    arguments = [script_path, '--preflight', '--project-root', project_root]
    if interaction_mode == 'check-only'
      arguments << '--check-only'
    end

    env = { 'JOBS_POD_INSTALL_HOOK' => '1', 'JOBS_POD_INSTALL_INTERACTION' => interaction_mode }
    succeeded = IO.pipe do |reader, writer|
      env['JOBS_POD_BREW_RECEIPT_FD'] = '8'
      status = system(env, '/bin/zsh', *arguments, 8 => writer, chdir: project_root)
      writer.close
      # 只取本次前置检查传回的一行路径，不等待可能仍持有管道的孙进程。
      result = reader.read_nonblock(4096, exception: false)
      if result.is_a?(String) && result.match?(%r{\A/[^\r\n\0]+/bin/brew\n\z})
        brew = result.chomp
        ENV['JOBS_POD_CHECKED_BREW'] = brew if File.file?(brew) && File.executable?(brew)
      end
      status
    end
    log('[PodInstallOfflineGuard] ⚠️ 前置辅助任务失败，继续 CocoaPods 原流程。') unless succeeded
  rescue StandardError => error
    log("[PodInstallOfflineGuard] ⚠️ 本地任务启动失败，继续 pod install：#{error.message}")
  end

  # update 没有安装前置报告。仅在用户确认辅助流程后解析一次可用的 brew，供后续任务共用。
  def prepare_update_homebrew!
    return unless File.basename($PROGRAM_NAME) == 'pod' && ARGV.find { |arg| !arg.start_with?('-') } == 'update'
    return if @brew_probed || skip_scripts? || interaction_mode != 'interactive' || !STDIN.tty?
    return if TRUTHY_VALUES.include?(ENV.fetch('JOBS_POD_INSTALL_OFFLINE', '').strip.downcase)

    @brew_probed = true
    candidates = ENV.fetch('PATH', '').split(File::PATH_SEPARATOR).map { |dir| File.join(dir, 'brew') }
    candidates.unshift(ENV['JOBS_HOMEBREW_BIN'])
    candidates.push('/opt/homebrew/bin/brew', '/usr/local/bin/brew', File.join(Dir.home, '.local/homebrew/bin/brew'))
    candidates.compact.uniq.each do |brew|
      next unless brew.start_with?('/') && brew.end_with?('/bin/brew') && File.file?(brew) && File.executable?(brew)

      # 一次只读查询同时验证命令能启动、前缀与入口匹配，避免二次 doctor 或维护询问。
      prefix, status = Open3.capture2({ 'HOMEBREW_NO_AUTO_UPDATE' => '1' }, brew, '--prefix', err: File::NULL)
      next unless status.success? && prefix.start_with?('/') && File.identical?(File.join(prefix.chomp, 'bin/brew'), brew)

      ENV['JOBS_POD_CHECKED_BREW'] = brew
      log("✔ 本次更新已确认 Homebrew 可用：#{brew}")
      break
    rescue SystemCallError
      next
    end
  end

  # Podfile 顶部调用入口。
  def guard!(project_root)
    @brew_probed = false
    ENV.delete('JOBS_POD_CHECKED_BREW')
    return unless pod_install_command?

    start_preflight!(File.expand_path(project_root))
  end
end
