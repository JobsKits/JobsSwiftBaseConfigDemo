# pod install --repo-update
# ================================== Podfile ==================================
# 直连终端共用展示逻辑，Xcode 和 Sourcetree 已有输出管道时不重复接管。
require_relative 'Scripts/ScriptsByPods/jobs_pod_output.rb/jobs_pod_output.rb'
JobsPodOutput.attach!

ENV['COCOAPODS_DISABLE_STATS'] = 'true'
require 'fileutils'
require 'rbconfig'
require 'shellwords'
require 'tmpdir'

jobs_pod_install_guard_path = File.join(
  __dir__,
  'Scripts/ScriptsByPods',
  '【MacOS】📦Pod Install离线保护.command',
  'jobs_pod_install_offline_guard.rb', 'jobs_pod_install_offline_guard.rb'
)
require jobs_pod_install_guard_path
JobsPodInstallOfflineGuard.guard!(__dir__)

def generate_jobs_spm_manifests
  spm_generator = File.join(__dir__, 'Scripts/ScriptsByPods', 'jobs_podspec_to_spm.rb', 'jobs_podspec_to_spm.rb')
  begin
    if !File.file?(spm_generator)
      warn "[JobsSPM] 找不到生成器，继续 pod install：#{spm_generator}"
    elsif !system(RbConfig.ruby, spm_generator, chdir: __dir__)
      warn '[JobsSPM] 本地 Swift Package 清单生成失败，继续 pod install。'
    end
  rescue SystemCallError => error
    warn "[JobsSPM] 生成器启动失败，继续 pod install：#{error.message}"
  end
end

# 安装启动时先用当前沙盒生成清单。成功退出时再读取这次安装的锁文件。
if JobsPodInstallOfflineGuard.pod_install_command?
  generate_jobs_spm_manifests
  at_exit do
    install_error = $!
    if install_error.nil? || (install_error.is_a?(SystemExit) && install_error.success?)
      generate_jobs_spm_manifests
    end
  end
end


# 同步准备当前安装进程的网络链路，让选源和后续源码下载继承同一配置。
jobs_pod_network_dir = File.join(__dir__, 'Scripts/ScriptsByPods', '【MacOS】🌐CocoaPods网络适配.command')
jobs_pod_network_path = File.join(jobs_pod_network_dir, 'jobs_cocoapods_network.rb', 'jobs_cocoapods_network.rb')
begin
  if File.file?(jobs_pod_network_path)
    require jobs_pod_network_path
    JobsCocoaPodsNetwork.apply!(project_root: __dir__)
  else
    warn '[PodNetwork] 网络适配模块缺失，沿用当前网络；请迁移完整脚本包。'
  end
rescue LoadError, SyntaxError, StandardError => error
  warn "[PodNetwork] 网络适配不可用，沿用当前网络（#{error.class}）。"
end

# 只在真实安装入口注册已核验依赖的官方归档回退，不改变依赖声明和版本。
jobs_pod_dependency_command = File.basename($PROGRAM_NAME) == 'pod' &&
  %w[install update].include?(ARGV.find { |argument| !argument.start_with?('-') })
if jobs_pod_dependency_command
  jobs_pod_download_fallback_path = File.join(jobs_pod_network_dir, 'jobs_cocoapods_download_fallback.rb', 'jobs_cocoapods_download_fallback.rb')
  begin
    if File.file?(jobs_pod_download_fallback_path)
      require jobs_pod_download_fallback_path
      JobsCocoaPodsDownloadFallback.install!
    else
      warn '[PodNetwork] 官方源码归档回退模块缺失，继续使用 CocoaPods 原下载器。'
    end
  rescue LoadError, SyntaxError, StandardError => error
    warn "[PodNetwork] 官方源码归档回退不可用，继续原下载流程（#{error.class}）。"
  end
end

# 源选择必须同步完成，才能影响本次依赖解析。
jobs_specs_source_path = File.join(
  __dir__,
  'Scripts/ScriptsByPods',
  '【MacOS】🌐CocoaPods源自动选择.command',
  'jobs_cocoapods_source.rb', 'jobs_cocoapods_source.rb'
)
begin
  if File.file?(jobs_specs_source_path)
    require jobs_specs_source_path
    JobsCocoaPodsSource.apply!(self, project_root: __dir__)
  else
    warn '[SpecsSource] 选源模块缺失，使用官方 CDN。请迁移完整脚本包。'
    source 'https://cdn.cocoapods.org/'
  end
rescue LoadError, SyntaxError, StandardError => error
  warn "[SpecsSource] 选源模块异常，使用官方 CDN：#{error.message}"
  source 'https://cdn.cocoapods.org/'
end
# 关键：恢复这段，避免 Assets.car 重复产物冲突
install! 'cocoapods',
  :deterministic_uuids => false,
  :disable_input_output_paths => true,
  :warn_for_unused_master_specs_repo => false
#  ,:generate_multiple_pod_projects => true # Flutter 和它不兼容，但是又是全局性的，必须注释
# ================================== Jobs Pods Script Runner ==================================
# 统一的构建设置（一次改全工程 & Pods）
JOBS_DEPLOYMENT_TARGET = '15.6'
JOBS_DISABLE_SCRIPT_SANDBOXING = 'NO'
# ⚠️ 与 post_install 保持一致（平台声明用稍高版本没问题，但 post_install 会强制 target 版本）
platform :ios, "#{JOBS_DEPLOYMENT_TARGET}"

# ScriptsByPods 下脚本已升级为"脚本完整文件名/脚本本体"结构；Podfile 统一走解析器兼容新旧路径。
JOBS_SCRIPTS_BY_PODS_DIR = File.expand_path('Scripts/ScriptsByPods', __dir__)
# 判断当前 iOS 工程是否集成了 Unity（或存在 Unity 导出的工程痕迹）
#
# 命中任一条件即可认为"有 Unity"：
# - ios/.DerivedDataUnity 存在
# - ios 目录下存在 Unity-iPhone.xcodeproj（Unity 导出工程常见）
# - ios 的上级目录（或更深层）存在 Unity 的 ProjectSettings/ProjectVersion.txt
def jobs_unity_integrated?(ios_dir)
  ios_dir = File.expand_path(ios_dir)

  derived = File.join(ios_dir, '.DerivedDataUnity')
  return true if File.directory?(derived)

  return true if Dir.glob(File.join(ios_dir, '**', 'Unity-iPhone.xcodeproj')).any?

  # Unity 项目通常在仓库根目录或子目录，Podfile 通常在 ios/ 或仓库根目录，所以从 ios_dir 的上级目录开始找
  repo_root = File.expand_path('..', ios_dir)
  return true if Dir.glob(File.join(repo_root, '**', 'ProjectSettings', 'ProjectVersion.txt')).any?

  false
end

# 清理 Unity Bee/Tundra / XCBuildData 缓存（机器/用户名切换后经常出现路径残留导致编译失败）
# - 典型报错：tundra.log.json 找不到 / build.db malformed
# - 解决：删掉 .DerivedDataUnity/Build/Intermediates 让它重新生成
def jobs_clean_unity_build_artifacts!(ios_dir)
  return if ENV['JOBS_POD_INSTALL_PURE'] == '1'

  ios_dir = File.expand_path(ios_dir)
  derived = File.join(ios_dir, '.DerivedDataUnity')
  intermediates = File.join(derived, 'Build', 'Intermediates')

  return unless File.directory?(intermediates)

  return unless jobs_confirm_pod_install_scripts?
  # 等待回车期间目录可能被替换，清理前再检查一次。
  safe_path = lambda do
    File.directory?(intermediates) &&
      [derived, File.dirname(intermediates), intermediates].none? { |path| File.symlink?(path) }
  end
  unless safe_path.call
    puts '⚠️  [Podfile] Unity 缓存路径无效或含符号链接，跳过清理。'
    return
  end
  puts "🧹 [Podfile] Unity 编译中间缓存（下次构建时重新生成）：#{intermediates}"
  input = jobs_read_pod_choice('👉 直接回车清理 Unity 编译中间缓存，输入任意字符后回车跳过：')
  return unless input && input.chomp.empty?
  unless safe_path.call
    puts '⚠️  [Podfile] Unity 缓存路径已变化，跳过清理。'
    return
  end

  begin
    FileUtils.rm_r(intermediates)
    puts "✅ [Podfile] Cleaned: #{intermediates}"
  rescue => e
    puts "⚠️  [Podfile] Failed to clean Unity intermediates: #{e}"
  end
end

# 终端才允许交互辅助写操作；查询、CI 和明确只读模式不隐式授权。
$jobs_confirm_pod_install_scripts = nil

def jobs_interactive_auxiliary_scripts?
  command = ARGV.find { |argument| !argument.start_with?('-') }
  return false unless File.basename($PROGRAM_NAME) == 'pod' && %w[install update].include?(command)
  return false if JobsPodInstallOfflineGuard.skip_scripts?
  return false unless JobsPodInstallOfflineGuard.interaction_mode == 'interactive'
  return true if STDIN.tty?

  puts 'ℹ️  [Podfile] 当前无可交互终端，跳过辅助脚本；请在终端运行。'
  false
end

# 外层捕获 Pod 输出时 Ruby 会缓存管道，先交付整行问题再读终端。
def jobs_read_pod_choice(question)
  STDOUT.puts(question)
  STDOUT.flush
  STDIN.gets
end

# 总确认只负责本次辅助流程，子脚本仍保留各自的安装、升级和危险操作选择。
def jobs_confirm_pod_install_scripts?
  return false unless jobs_interactive_auxiliary_scripts?
  return $jobs_confirm_pod_install_scripts unless $jobs_confirm_pod_install_scripts.nil?

  puts
  puts '🧩 [Podfile] 将进入 Flutter / Unity 辅助脚本，各项操作仍分别确认。'
  input = jobs_read_pod_choice('👉 直接回车继续 Flutter / Unity 辅助流程，输入任意字符后回车跳过：')
  $jobs_confirm_pod_install_scripts = !input.nil? && input.chomp.empty?
end

# 用专用描述符核对返回请求，保留子脚本真实退出码，包括业务失败的 75。
def jobs_run_child_with_config_back(script_env, command, base_dir)
  IO.pipe do |reader, writer|
    succeeded = system(script_env.merge('JOBS_POD_CONFIG_PARENT' => '1'), *command, 9 => writer, chdir: base_dir)
    exit_status = $?&.exitstatus
    writer.close
    back_requested = exit_status == 75 && reader.read_nonblock(1, exception: false) == 'B'
    [succeeded, back_requested]
  end
end

# 统一运行外置脚本（chmod +x / 统一输出 / 统一失败提示）
#
# 用法：
# jobs_run_external_script(
#   'Scripts/ScriptsByPods/xxx.sh', # 兼容 Scripts/ScriptsByPods/xxx.sh/xxx.sh
#   desc: 'xxx',
#   log_path: '/tmp/xxx.log',
#   required: false,
#   condition: -> { true }
# )

# 解析 ScriptsByPods 新目录结构：
# - 旧结构：Scripts/ScriptsByPods/xxx.sh
# - 新结构：Scripts/ScriptsByPods/xxx.sh/xxx.sh
# 这样 Podfile 调用方仍传旧式相对路径，真正执行时自动落到同名文件夹里的脚本本体。
def jobs_resolve_external_script_path(rel_path, base_dir: __dir__)
  direct_path = File.expand_path(rel_path, base_dir)
  return direct_path if File.file?(direct_path)

  wrapped_path = File.join(File.dirname(direct_path), File.basename(direct_path), File.basename(direct_path))
  return wrapped_path if File.file?(wrapped_path)

  direct_path
end

# 按脚本 shebang 选择解释器，避免新版 zsh 脚本被 bash 强行执行。
def jobs_external_script_command(script_path)
  first_line = ''

  begin
    File.open(script_path, 'r:utf-8') { |file| first_line = file.readline.to_s.strip }
  rescue
    first_line = ''
  end

  return ['/bin/zsh', script_path] if first_line.include?('zsh') || File.extname(script_path) == '.command'
  return ['/bin/bash', script_path] if first_line.include?('bash')

  [script_path]
end

def jobs_run_external_script(rel_path, desc:, base_dir: __dir__, log_path: nil, required: false, condition: nil, confirm: true, reconfirm: nil)
  return false unless jobs_interactive_auxiliary_scripts?

  initial_confirmation = confirm && $jobs_confirm_pod_install_scripts.nil?
  if confirm && !jobs_confirm_pod_install_scripts?
    puts "⏭️  [Podfile] Skip script: #{desc}"
    return false
  end

  requested_script = File.expand_path(rel_path, base_dir)
  script = jobs_resolve_external_script_path(rel_path, base_dir: base_dir)

  if script != requested_script
    puts "📁 [Podfile] Resolved wrapped script: #{script}"
  end

  unless File.file?(script)
    msg = "[Podfile] ❌ 找不到脚本：#{script}（请确认脚本路径是否正确）"
    if required
      raise msg
    else
      puts "⚠️  #{msg}，已跳过（required=false）"
      return false
    end
  end

  if condition && !condition.call
    puts "ℹ️  [Podfile] Skip: #{desc}（条件不满足）"
    return false
  end

  JobsPodInstallOfflineGuard.prepare_update_homebrew! if confirm
  command = jobs_external_script_command(script)
  can_return_to_parent = initial_confirmation || reconfirm
  ok = loop do
    puts "🔧 [Podfile] #{desc}"
    puts "🔧 [Podfile] Run: #{command.join(' ')}"
    script_env = { 'JOBS_POD_INSTALL_HOOK' => '1', 'JOBS_POD_INSTALL_INTERACTION' => 'interactive' }
    if can_return_to_parent
      succeeded, back_requested = jobs_run_child_with_config_back(script_env, command, base_dir)
    else
      script_env['JOBS_POD_CONFIG_PARENT'] = nil
      succeeded = system(script_env, *command, chdir: base_dir)
      back_requested = false
    end
    break succeeded unless back_requested

    if initial_confirmation
      $jobs_confirm_pod_install_scripts = nil
      confirmed = jobs_confirm_pod_install_scripts?
    else
      confirmed = reconfirm.call
    end
    unless confirmed
      puts "⏭️  [Podfile] Skip script: #{desc}"
      return false
    end
  end

  if ok
    puts "✅ [Podfile] Done: #{desc}"
    puts "🧾 [Podfile] Log: #{log_path}" if log_path
    true
  else
    msg = "[Podfile] ⚠️ #{desc} 执行失败（non-blocking）。请查看日志：#{log_path || '脚本自身日志'}"
    if required
      raise msg
    else
      puts msg
      false
    end
  end
end

# Flutter 生成文件里可能残留本机绝对路径；加载前先确认根 podhelper 可用。
def jobs_flutter_generated_xcconfig_path(flutter_application_path)
  File.join(flutter_application_path, '.ios', 'Flutter', 'Generated.xcconfig')
end

def jobs_flutter_module_podhelper_path(flutter_application_path)
  File.join(flutter_application_path, '.ios', 'Flutter', 'podhelper.rb')
end

# 只读取配置值，不能执行其它电脑带来的生成脚本。
def jobs_flutter_generated_setting(flutter_application_path, setting_name)
  generated_xcconfig = jobs_flutter_generated_xcconfig_path(flutter_application_path)
  return nil unless File.file?(generated_xcconfig)

  values = []
  File.foreach(generated_xcconfig) do |line|
    match = line.match(/\A\s*#{Regexp.escape(setting_name)}\s*=\s*(.*?)\s*\z/)
    next unless match

    values << match[1].to_s.strip
  end
  return nil unless values.length == 1 && !values.first.empty?

  File.expand_path(values.first, File.dirname(generated_xcconfig))
rescue => e
  puts "⚠️  [Podfile] 读取 Flutter Generated.xcconfig 失败：#{e}"
  nil
end

# 规范化符号链接，避免同一 Flutter module 的路径别名被误判为迁移。
def jobs_flutter_same_path?(left, right)
  return false unless left && right

  left = File.exist?(left) ? File.realpath(left) : File.expand_path(left)
  right = File.exist?(right) ? File.realpath(right) : File.expand_path(right)
  left == right
rescue StandardError
  false
end

# 从当前 module 的生成配置中定位实际 Flutter SDK。
def jobs_flutter_root_from_generated_xcconfig(flutter_application_path)
  jobs_flutter_generated_setting(flutter_application_path, 'FLUTTER_ROOT')
end

def jobs_flutter_root_podhelper_path(flutter_root)
  File.join(flutter_root, 'packages', 'flutter_tools', 'bin', 'podhelper.rb')
end

def jobs_flutter_podhelper_ready?(flutter_application_path)
  flutter_podhelper = jobs_flutter_module_podhelper_path(flutter_application_path)
  unless File.file?(flutter_podhelper)
    puts "⚠️  [Podfile] 找不到 Flutter module podhelper：#{flutter_podhelper}"
    return false
  end

  flutter_root = jobs_flutter_root_from_generated_xcconfig(flutter_application_path)
  unless flutter_root
    puts "⚠️  [Podfile] 找不到 Generated.xcconfig 里的 FLUTTER_ROOT，需重新执行 flutter pub get"
    return false
  end

  root_podhelper = jobs_flutter_root_podhelper_path(flutter_root)
  unless File.file?(root_podhelper)
    puts "⚠️  [Podfile] Flutter 根 podhelper 不存在：#{root_podhelper}"
    return false
  end

  generated_application = jobs_flutter_generated_setting(flutter_application_path, 'FLUTTER_APPLICATION_PATH')
  unless jobs_flutter_same_path?(generated_application, flutter_application_path)
    puts "⚠️  [Podfile] Flutter module 路径已迁移，需重新生成当前电脑的 iOS 配置：#{generated_application}"
    return false
  end

  export_path = File.join(flutter_application_path, '.ios', 'Flutter', 'flutter_export_environment.sh')
  unless File.file?(export_path)
    puts "⚠️  [Podfile] Flutter 导出环境脚本缺失：#{export_path}"
    return false
  end
  exported = {}
  exported_counts = Hash.new(0)
  File.foreach(export_path) do |line|
    match = line.match(/\A\s*export\s+"(FLUTTER_ROOT|FLUTTER_APPLICATION_PATH)=(.*)"\s*\z/)
    next unless match

    exported_counts[match[1]] += 1
    exported[match[1]] = match[2]
  end
  return true if exported_counts.values == [1, 1] &&
    jobs_flutter_same_path?(exported['FLUTTER_ROOT'], flutter_root) &&
    jobs_flutter_same_path?(exported['FLUTTER_APPLICATION_PATH'], flutter_application_path)

  puts '⚠️  [Podfile] Flutter 导出环境与当前 SDK / module 路径不一致，需重新生成 iOS 配置。'
  false
rescue StandardError => error
  puts "⚠️  [Podfile] Flutter 生成文件健康检查失败：#{error.message}"
  false
end

def jobs_write_flutter_placeholder_podhelper
  # 保留旧调用接口；固定占位定义只驻留内存，查询或只读模式不创建辅助文件。
  TOPLEVEL_BINDING.eval(<<~'RUBY', __FILE__, __LINE__ + 1)
    def install_all_flutter_pods(flutter_application_path = nil)
      puts "⚠️  [podhelper.rb] Placeholder: skip install_all_flutter_pods(#{flutter_application_path})"
    end

    def flutter_post_install(installer, skip: false)
      puts "⚠️  [podhelper.rb] Placeholder: skip flutter_post_install"
    end
  RUBY
  :jobs_in_memory_flutter_podhelper
rescue => e
  puts "⚠️  [Podfile] 声明 Flutter 内存占位 podhelper 失败：#{e}"
  nil
end

def jobs_resolve_flutter_podhelper(flutter_application_path)
  flutter_podhelper = jobs_flutter_module_podhelper_path(flutter_application_path)
  return flutter_podhelper if jobs_flutter_podhelper_ready?(flutter_application_path)

  puts "⚠️  [Podfile] Flutter 生成文件不可用，将加载占位 podhelper，跳过 Flutter Pods 集成"
  jobs_write_flutter_placeholder_podhelper
end

def jobs_load_flutter_podhelper(flutter_application_path)
  flutter_podhelper = jobs_resolve_flutter_podhelper(flutter_application_path)
  if flutter_podhelper == :jobs_in_memory_flutter_podhelper
    puts 'ℹ️  [Podfile] 已使用内存占位 podhelper，未写入辅助文件。'
    return true
  end
  unless flutter_podhelper && File.file?(flutter_podhelper)
    puts "⚠️  [Podfile] 没有可加载的 Flutter podhelper，已跳过"
    return false
  end

  puts "📦 [Podfile] Load Flutter podhelper: #{flutter_podhelper}"
  load flutter_podhelper
  true
end

# 按用户选择执行 SPM 编译门禁；脚本缺失或主动跳过时不阻塞 pod install。
def run_spm_validation_script
  return false if ENV['JOBS_POD_INSTALL_PURE'] == '1'

  relative_path = File.join(
    'Scripts',
    '【MacOS】🧠编译通过方可集成进SPM.command',
    '【MacOS】🧠编译通过方可集成进SPM.command'
  )
  script_path = File.expand_path(relative_path, __dir__)

  unless File.file?(script_path)
    puts "⚠️  [SPMValidation] 脚本不存在，已跳过，pod install 继续：#{script_path}"
    return false
  end

  return false unless jobs_interactive_auxiliary_scripts?
  return false unless jobs_confirm_spm_validation?

  jobs_run_external_script(
    relative_path,
    desc: 'Validate local Swift Package (optional)',
    base_dir: __dir__,
    log_path: '/tmp/【MacOS】🧠编译通过方可集成进SPM.log',
    required: true,
    confirm: false,
    reconfirm: method(:jobs_confirm_spm_validation?)
  )
end

# 选择是否进入 SPM 门禁；子脚本回退时重新展示相同的授权页。
def jobs_confirm_spm_validation?
  puts
  puts '🧠 [SPMValidation] 是否执行本地 Swift Package 编译、测试与 Client 验证？'
  input = jobs_read_pod_choice('👉 直接回车跳过 SPM 验证，输入任意字符后回车执行：')
  # 终端转义序列可能来自返回时仍按住的方向键；不构成执行授权。
  should_run = !input.nil? && !input.chomp.empty? && !input.include?("\e")

  unless should_run
    puts "⏭️  [SPMValidation] 用户选择跳过，pod install 继续。"
    return false
  end

  true
end

# CocoaPods 写入工作区后同步恢复 PIF 会话。
def recover_xcode_pif_after_pod_install!
  script_name = '【MacOS】🧹恢复Xcode PIF构建会话.command'
  script_path = File.join(__dir__, 'Scripts/ScriptsByPods', script_name, script_name)
  unless File.file?(script_path)
    raise Pod::Informative, "[PIF] 找不到恢复脚本：#{script_path}"
  end

  command = ['/bin/zsh', script_path, '--pod-install-hook', '--project-root', __dir__]
  return if system(*command, chdir: __dir__)

  raise Pod::Informative, "[PIF] 工程已集成，但 PIF 恢复失败，CocoaPods 尚未完成收尾。处理后请重新运行 pod install。\n" \
                          "如需单独恢复和验证 PIF，可运行：#{Shellwords.join(command)}"
end

# 统一执行 pod install 后置脚本；子脚本失败只警告，不改变安装结果。
def run_pod_install_post_scripts(pif_recovered: false)
  return if JobsPodInstallOfflineGuard.skip_scripts?

  script_path = jobs_resolve_external_script_path(
    File.join('Scripts/ScriptsByPods', '【MacOS】📦Pod Install离线保护.command'),
    base_dir: __dir__
  )

  unless File.file?(script_path)
    Pod::UI.puts "[PodInstallPostScripts] skip, script not found: #{script_path}" if defined?(Pod::UI)
    return
  end

  arguments = [script_path, '--post-integrate', '--project-root', __dir__]
  if %w[1 true yes y on].include?(ENV.fetch('JOBS_POD_INSTALL_POST_SCRIPTS_CHECK_ONLY', '').strip.downcase)
    arguments << '--check-only'
  end
  succeeded = system(
    {
      'JOBS_POD_INSTALL_HOOK' => '1',
      'JOBS_POD_INSTALL_INTERACTION' => JobsPodInstallOfflineGuard.interaction_mode,
      'JOBS_POD_INSTALL_PIF_RECOVERED' => pif_recovered ? '1' : nil
    },
    '/bin/zsh',
    *arguments,
    chdir: __dir__
  )
  return if succeeded

  Pod::UI.puts '[PodInstallPostScripts] ⚠️ 存在失败项；pod install 主流程已完成' if defined?(Pod::UI)
rescue => e
  Pod::UI.puts "[PodInstallPostScripts] ⚠️ 后置脚本异常，已跳过：#{e.message}" if defined?(Pod::UI)
end

def jobs_configure_podfile_text_reference(file_ref, name, path)
  file_ref.name = name
  file_ref.path = path
  file_ref.source_tree = 'SOURCE_ROOT'
  file_ref.include_in_index = '1'
  file_ref.explicit_file_type = 'text.script.ruby'
  file_ref.last_known_file_type = 'text'
  file_ref.xc_language_specification_identifier = 'xcode.lang.ruby'
  file_ref.tab_width = '2'
  file_ref.indent_width = '2'
end

# CocoaPods 每次重建 Pods 工程后，重新把两份依赖入口放回根分组。
def jobs_patch_pods_project_podfile_references!(installer)
  pods_project = installer.pods_project
  project_file_path = File.join(pods_project.path.to_s, 'project.pbxproj')
  original_project_text = File.binread(project_file_path) if File.file?(project_file_path)
  root_group = pods_project.main_group
  wanted_files = {
    'Podfile' => '../Podfile',
    'Podfile.deps' => '../Podfile.deps'
  }

  wanted_files.each do |name, path|
    existing_refs = pods_project.files.select do |ref|
      ref.path == path || ref.name == name
    end
    root_refs = root_group.children.grep(Xcodeproj::Project::Object::PBXFileReference)
    file_ref = root_refs.find { |ref| ref.path == path || ref.name == name }
    file_ref ||= root_group.new_file(path)

    jobs_configure_podfile_text_reference(file_ref, name, path)
    existing_refs.each do |ref|
      next if ref == file_ref

      ref.remove_from_project
    end

    root_group.children.delete(file_ref)
    root_group.children.insert(name == 'Podfile' ? 0 : 1, file_ref)
  end

  pods_project.save
  verified_project = Xcodeproj::Project.open(pods_project.path)
  raise 'Pods.xcodeproj root object is not PBXProject' unless verified_project.root_object.isa == 'PBXProject'

  wanted_files.each do |name, path|
    matching_refs = verified_project.files.select do |ref|
      ref.path == path || ref.name == name
    end
    raise "#{name} reference verification failed" unless matching_refs.one?
  end
  Pod::UI.puts '[PodfileRefs] Podfile and Podfile.deps are visible in the Pods root group' if defined?(Pod::UI)
rescue => e
  File.binwrite(project_file_path, original_project_text) if project_file_path && original_project_text
  Pod::UI.puts "[PodfileRefs] ⚠️ enhancement skipped and original project restored: #{e}" if defined?(Pod::UI)
end

# 统一写入 build settings（对某个 target 的所有 config）
def jobs_apply_build_settings!(target, settings)
  target.build_configurations.each do |config|
    settings.each { |k, v| config.build_settings[k] = v }
  end
end

# 给宿主工程（App/Unity 导出的 user project）写入设置
def jobs_patch_user_projects!(installer)
  installer.aggregate_targets.group_by(&:user_project).each do |user_project, aggregates|
    next unless user_project

    user_project.native_targets.each do |t|
      t.build_configurations.each do |config|
        config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = JOBS_DEPLOYMENT_TARGET
        sandbox_key = 'ENABLE_USER_SCRIPT_SANDBOXING'
        # Pods 已提供相同设置时继承 xcconfig，避免 target 覆盖警告。
        inherits_sandbox_setting = aggregates.any? do |aggregate|
          aggregate.user_targets.include?(t) &&
            aggregate.xcconfigs[config.name]&.to_hash&.[](sandbox_key) == JOBS_DISABLE_SCRIPT_SANDBOXING
        end

        if inherits_sandbox_setting
          config.build_settings.delete(sandbox_key)
        else
          config.build_settings[sandbox_key] = JOBS_DISABLE_SCRIPT_SANDBOXING
        end
      end
    end

    user_project.save
  end
end

# SwiftPM 清单仅在自有 Pod 根目录生效，不处理手动集成的第三方源码。
def jobs_local_pod_manifest?(ref)
  return false unless ref&.path == 'Package.swift'

  directory = ref.real_path.dirname
  name = directory.basename.to_s
  directory.parent.to_s == File.join(__dir__, 'JobsByPods') &&
    name.end_with?('@Pods') && !name.start_with?('ManualBy')
end

# 给 Pods 工程写入设置
def jobs_patch_pods_project!(installer)
  pods_project = installer.pods_project
  pods_project.targets.each do |t|
    jobs_apply_build_settings!(
      t,
      {
        # macOS 15 以后权限更严格；使用 CocoaPods 集成时常需要关闭脚本沙盒
        'ENABLE_USER_SCRIPT_SANDBOXING' => JOBS_DISABLE_SCRIPT_SANDBOXING,
        'IPHONEOS_DEPLOYMENT_TARGET'    => JOBS_DEPLOYMENT_TARGET
      }
    )
    # 只在源码通配符误收 SwiftPM 清单的目标中排除它。
    sources = t.build_phases.find { |phase| phase.isa == 'PBXSourcesBuildPhase' }
    next unless sources&.files_references&.any? { |ref| jobs_local_pod_manifest?(ref) }

    t.build_configurations.each do |config|
      excluded = Array(config.build_settings.fetch('EXCLUDED_SOURCE_FILE_NAMES', '$(inherited)'))
      config.build_settings['EXCLUDED_SOURCE_FILE_NAMES'] = excluded | ['Package.swift']
    end
  end
  pods_project.save
end

# Xcode 26+ 会把 netinet6/in6.h 视作私有头，部分第三方库仍保留旧引用。
def patch_private_netinet6_header_imports
  return if ENV['JOBS_POD_INSTALL_PURE'] == '1'

  patch_targets = {
    'AFNetworking' => File.join(__dir__, 'Pods', 'AFNetworking', 'AFNetworking'),
  }

  patch_targets.each do |label, root|
    next unless Dir.exist?(root)

    changed_count = 0
    Dir.glob(File.join(root, '**', '*.{h,m,mm,c,cpp}')).each do |path|
      next unless File.file?(path)

      text = File.read(path)
      new_text = text.gsub(/^\s*#\s*import\s+<netinet6\/in6\.h>\s*\n/, '')
      next if new_text == text

      FileUtils.chmod('u+w', path) rescue nil
      File.write(path, new_text)
      changed_count += 1
    end

    Pod::UI.puts "[#{label}] removed netinet6/in6.h imports from #{changed_count} files" if defined?(Pod::UI) && changed_count.positive?
  end
end

use_frameworks! :linkage => :static
inhibit_all_warnings!

# ================================== Flutter Module ==================================
# 说明：pod install 需要依赖 Flutter 生成的 .ios/Flutter/podhelper.rb。
# 有些工程在首次 checkout 或清缓存后会缺这个文件，需要先进入 Flutter module 执行 flutter pub get。
FLUTTER_APPLICATION_PATH = File.expand_path('./my_flutter', __dir__)

# 每次 pod install 都先检查 Flutter 环境（FVM 安装支持 Homebrew → 官方回退）
jobs_run_external_script(
  'Scripts/ScriptsByPods/【MacOS】配置Flutter环境.sh',
  desc: 'Prepare Flutter environment (FVM with official fallback + flutter pub get)',
  base_dir: __dir__,
  log_path: '/tmp/配置Flutter环境.log',
  required: false
)

unless jobs_flutter_podhelper_ready?(FLUTTER_APPLICATION_PATH)
  # 遍历工程找到 Flutter 目录，执行 flutter pub get，刷新 podhelper.rb / Generated.xcconfig
  jobs_run_external_script(
    'Scripts/ScriptsByPods/【MacOS】拉取Flutter侧三方资源.sh',
    desc: 'Ensure Flutter podhelper.rb (flutter pub get)',
    base_dir: __dir__,
    log_path: '/tmp/拉取Flutter侧三方资源.log',
    required: false
  )
end

# 预留钩子，供主 target 按需调用
def cocoPodsConfig
  # 按需扩展
end

# 加载拆分出来的依赖定义（相对路径；缺失时不阻塞 pod install）
deps_candidates = [
  File.join(__dir__, 'Podfile.deps'),
  File.join(__dir__, 'Podfile.deps.rb'),
]
deps_path = deps_candidates.find { |p| File.exist?(p) }
if deps_path
  puts "📦 [Podfile] Load: #{deps_path}"
  # 用 instance_eval 保持原有 DSL 兼容；并且不依赖 $LOAD_PATH
  instance_eval(File.read(deps_path), deps_path, 1)

  # ============================== 目标工程（新工程记得改名） ==============================
  # ❤️ 新工程需要修改这里：把目标名替换为实际 target 名字
  target 'JobsSwiftBaseConfigDemo' do
    inhibit_all_warnings!
    use_frameworks! :linkage => :static
    # use_frameworks! :linkage => :dynamic

    flutter_application_path = FLUTTER_APPLICATION_PATH
    flutter_podhelper = jobs_flutter_module_podhelper_path(flutter_application_path)
    if defined?(jobs_load_flutter_podhelper) && jobs_load_flutter_podhelper(flutter_application_path)
      install_all_flutter_pods(flutter_application_path) if defined?(install_all_flutter_pods)
    elsif File.file?(flutter_podhelper)
      load flutter_podhelper
      install_all_flutter_pods(flutter_application_path) if defined?(install_all_flutter_pods)
    else
      puts "⚠️  [Podfile] 找不到 #{flutter_podhelper}，已跳过 Flutter Pods 集成"
    end

    debugPods
    testPods
    swiftAppCommon
    byJobs

    # YTKNetwork Demo 使用的旧版网络依赖
    pod 'YTKNetwork'
    pod 'AFNetworking'

    target 'JobsSwiftBaseConfigDemoTests' do
      inherit! :search_paths
    end
    # cocoPodsConfig
  end
else
  puts "⚠️  [Podfile] 找不到 Podfile.deps / Podfile.deps.rb（将跳过依赖定义加载；请确认文件已在工程根目录）"
end

# pre_install：修复 Unity Bee/Tundra 缓存路径问题（否则此工程项目代码迁移到其他机器会无法编译通过）
# 官方给的 workaround 就是删掉 Library/Il2cppBuildCache（Unity 2022.1+ 已修，Unity 2021 系列不打算修）
pre_install do |installer|
  # FMDB 的导入符号绑定到系统 libsqlite3；WCDB 继续使用其静态 SQLCipher。
  installer.pod_targets.select { |target| target.root_spec.name == 'FMDB' }.each do |target|
    target.define_singleton_method(:build_type) { Pod::BuildType.dynamic_framework }
  end

  # CocoaPods 集成前可选触发本地 SPM 门禁；一旦执行，验证失败将停止集成。
  run_spm_validation_script

  jobs_clean_unity_build_artifacts!(__dir__) if jobs_unity_integrated?(__dir__)

  jobs_run_external_script(
    'Scripts/ScriptsByPods/【MacOS】清理Unity缓存.sh',
    desc: 'Clean Unity cache (optional)',
    base_dir: __dir__,
    log_path: '/tmp/清理Unity缓存.log',
    required: false,
    # 安全保护：没有 Unity（或不是 Unity 导出工程）就跳过
    condition: -> { jobs_unity_integrated?(__dir__) }
  )

  jobs_run_external_script(
    'Scripts/ScriptsByPods/【MacOS】解压Unity大资源.sh',
    desc: 'Unpack Unity large resources (optional)',
    base_dir: __dir__,
    log_path: '/tmp/解压Unity大资源.log',
    required: false,
    # 安全保护：没有 Unity（或不是 Unity 导出工程）就跳过
    condition: -> { jobs_unity_integrated?(__dir__) }
  )
end

post_install do |installer|
  flutter_post_install(installer) if defined?(flutter_post_install)

  # FMDB 已在自身动态框架中链接系统 SQLite。宿主的 SQLite 符号交给 WCDB 的 SQLCipher。
  installer.aggregate_targets.select { |target| target.label == 'Pods-JobsSwiftBaseConfigDemo' }.each do |target|
    target.xcconfigs.each do |configuration, config|
      next unless config.other_linker_flags.fetch(:libraries).delete?('sqlite3')

      config.save_as(target.xcconfig_path(configuration))
    end
  end

  # -------- 1、统一工程 build settings（宿主工程 + Pods） --------
  jobs_patch_user_projects!(installer)
  jobs_patch_pods_project!(installer)
  patch_private_netinet6_header_imports

end

# 将项目选定的 AI Skills 安装留在已完成 CocoaPods 集成的工程内。
def jobs_install_project_ai_skills
  skip_keys = %w[JOBS_SKIP_AI_SKILLS JOBS_POD_INSTALL_PURE JOBS_POD_INSTALL_SKIP_EXTERNAL_SCRIPTS]
  return if skip_keys.any? { |key| %w[1 true yes y on].include?(ENV.fetch(key, '').strip.downcase) }

  script_path = File.join(__dir__, 'Scripts', 'ScriptsByAI.command', 'ScriptsByAI.command')
  unless File.file?(script_path)
    warn "[ScriptsByAI] 安装入口不存在：#{script_path}"
    return
  end

  unless system('/bin/zsh', script_path, '--yes', chdir: __dir__)
    warn '[ScriptsByAI] 项目 Skills 安装失败，CocoaPods 集成结果已保留。'
  end
rescue SystemCallError => error
  warn "[ScriptsByAI] 无法启动安装入口：#{error.message}"
end

# post_integrate 在锁文件落盘前执行，成功退出时再按最终版本生成官网数据。
def jobs_schedule_dependency_sync
  return unless File.basename($PROGRAM_NAME) == 'pod'
  return unless %w[install update].include?(ARGV.find { |arg| !arg.start_with?('-') })
  return unless JobsPodInstallOfflineGuard.interaction_mode == 'interactive'

  at_exit do
    failure = $!
    next unless failure.nil? || (failure.is_a?(SystemExit) && failure.success?)

    begin
      unless File.file?(File.join(__dir__, 'Podfile.lock'))
        warn '[PodGraph] 未写入 Podfile.lock，保留上次依赖数据。'
        next
      end
      # 共用当前 Ruby 进程，精简模式也不启动外部工具或网络请求。
      require File.join(__dir__, 'Scripts/ScriptsByPods', '【MacOS】🔍查询Xcode工程依赖关系.command',
                        'generate_graph.rb', 'generate_graph.rb')
      unless ::PodGraph.run(['--root', __dir__]).zero?
        warn '[PodGraph] 官网依赖数据未同步，请检查 Podspec 和锁文件。'
      end
    rescue LoadError, SyntaxError, StandardError => error
      warn "[PodGraph] 官网数据更新失败，保留安装结果：#{error.message}"
    end
  end
end

post_integrate do |installer|
  jobs_patch_pods_project_podfile_references!(installer)
  recover_xcode_pif_after_pod_install! unless installer.update
  run_pod_install_post_scripts(pif_recovered: !installer.update)
  jobs_install_project_ai_skills unless installer.update
  jobs_schedule_dependency_sync
end
