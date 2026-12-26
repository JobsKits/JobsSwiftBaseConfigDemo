# frozen_string_literal: true

require 'open3'

# 保存当次 CocoaPods 进程的交互策略和更新工具状态。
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

  # 只接受明确的只读模式；无终端时不得默认授权辅助写操作。
  def interaction_mode
    mode = ENV.fetch('JOBS_POD_INSTALL_INTERACTION', 'interactive').strip.downcase
    return mode if mode == 'skip'
    return 'check-only' if TRUTHY_VALUES.include?(ENV.fetch(POST_SCRIPTS_CHECK_ONLY_ENV, '').strip.downcase)

    mode
  end

  # 与 Podfile 和集成后的调度器共用跳过规则。
  def skip_scripts?
    %w[JOBS_POD_INSTALL_PURE JOBS_POD_INSTALL_SKIP_EXTERNAL_SCRIPTS].any? do |key|
      TRUTHY_VALUES.include?(ENV.fetch(key, '').strip.downcase)
    end
  end

  # 交互式更新确认后只查询一次本机 brew，供后续辅助任务共用。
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

  # 保留 Podfile 的调用签名。初始化只清除旧状态，不读取输入或启动子进程。
  def guard!(_project_root)
    @brew_probed = false
    ENV.delete('JOBS_POD_CHECKED_BREW')
    nil
  end
end
