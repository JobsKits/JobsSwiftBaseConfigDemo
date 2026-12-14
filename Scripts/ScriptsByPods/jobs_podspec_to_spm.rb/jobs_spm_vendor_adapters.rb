# frozen_string_literal: true

require 'digest'
require 'fileutils'
require 'json'
require 'open3'
require 'pathname'
require 'shellwords'
require 'tmpdir'

# Builds local Swift packages from the exact CocoaPods sandbox inputs without editing them.
class JobsSPMVendorAdapters
  MARKER = '.jobs-spm-vendor.json'
  CLANG_SOURCES = %w[.m .mm .c .cc .cpp .cxx .c++ .s .S].freeze
  RESOURCE_CONTAINERS = %w[.bundle .xcassets .lproj .storyboardc .xcdatamodeld].freeze

  Input = Struct.new(:pod, :spec, :directory, :version, :accessors, :dependencies, :ios, keyword_init: true)
  PackageReference = Struct.new(:directory, :url, :version, :product, :ios, :owned_dependencies, keyword_init: true) do
    def identity
      location = directory ? directory.basename.to_s : url.split('/').last.delete_suffix('.git')
      location.downcase
    end

    def declaration(relative_to:)
      if directory
        ".package(path: #{directory.relative_path_from(relative_to).to_s.to_json})"
      else
        ".package(url: #{url.to_json}, exact: #{version.to_json})"
      end
    end
  end

  attr_reader :issues

  def initialize(root, path:, external: {})
    @root = Pathname(root).realpath
    @target = Pathname(path).expand_path
    @sandbox = @root / 'Pods'
    @external = external
    @issues = {}
    @input = {}
    @references = {}
    @pending = []
  end

  def prepare(names)
    candidates = names.uniq.sort
    manifest = @sandbox / 'Manifest.lock'
    return unavailable(candidates, '未安装 CocoaPods 沙盒；安装完成后可生成本地依赖') unless manifest.file?

    @lock = Pod::Lockfile.from_file(manifest)
    @installed = @lock.pod_names.group_by { |subspec| subspec.split('/').first }
    @external_sources = @lock.internal_data.fetch('EXTERNAL SOURCES', {})
    @sources = Pod::Config.instance.sources_manager.all
    validate_output_path!

    candidates.each_with_object({}) do |requested, mapping|
      reference = package_for(requested)
      next unless reference

      location = if reference.directory
                   { 'path' => reference.directory.relative_path_from(@root).to_s }
                 else
                   { 'url' => reference.url, 'version' => reference.version, 'native' => true }
                 end
      mapping[requested] = location.merge(
        'product' => reference.product,
        'ios' => reference.ios,
        'owned_dependencies' => reference.owned_dependencies
      )
    end
  end

  private

  def unavailable(names, message)
    names.each { |name| @issues[name] = message }
    {}
  end

  def validate_output_path!
    relative = @target.relative_path_from(@root).to_s
    raise '本地依赖输出目录必须位于工程内的 SPMSupport 下' unless relative.start_with?('SPMSupport/')

    cursor = @root
    relative.split('/').each do |segment|
      cursor /= segment
      raise "本地依赖输出路径包含符号链接（#{segment}）" if cursor.symlink?
    end
  end

  def package_for(requested)
    if (reference = configured_package(requested))
      return reference
    end

    pod = requested.split('/').first
    return reject(requested, '当前沙盒没有安装该依赖或 subspec') unless @installed.fetch(pod, []).include?(requested)
    return reject(requested, '锁定的 IJKMediaFramework 0.1.5 缺少 arm64 模拟器二进制') if legacy_ijk_subspec?(requested)
    return reject(requested, '该 subspec 未纳入本地库产品') unless selected_subspec?(pod, requested)

    return @references[pod] if @references.key?(pod)
    return reject(requested, "适配包存在依赖环（#{(@pending + [pod]).join(' → ')}）") if @pending.include?(pod)

    @pending << pod
    begin
      input = read_input(pod)
      reference = owned_reference(input) || build_package(input)
      @references[pod] = reference
    rescue Pod::Informative, RuntimeError => error
      # Unexpected generator defects must fail instead of shrinking the aggregate.
      raise unless error.is_a?(Pod::Informative) || error.instance_of?(RuntimeError)

      reject(requested, error.message.lines.first.to_s.strip)
    ensure
      @pending.pop
    end
  end

  def reject(name, reason)
    @issues[name] = reason
    nil
  end

  def configured_package(name)
    entry = @external[name]
    return unless entry

    attributes = {
      product: entry.fetch('product'), ios: entry.fetch('ios', '12.0'), owned_dependencies: []
    }
    if entry.key?('path')
      directory = @root / entry.fetch('path')
      return unless (directory / 'Package.swift').file?

      PackageReference.new(**attributes, directory: directory)
    elsif entry['native']
      PackageReference.new(**attributes, url: entry.fetch('url'), version: entry.fetch('version'))
    end
  end

  def legacy_ijk_subspec?(name)
    name == 'ZFPlayer/ijkplayer' && @lock.version('IJKMediaFramework').to_s == '0.1.5'
  end

  def selected_subspec?(pod, name)
    subspecs = @external.fetch(pod, {})['pod_subspecs']
    name == pod || !subspecs || subspecs.include?(name.delete_prefix("#{pod}/"))
  end

  def read_input(name)
    @input[name] ||= begin
      version = @lock.version(name).to_s
      external = @external_sources.fetch(name, {})
      local_path = external[:path] || external[':path'] || external['path']
      directory = (local_path ? @root / local_path : @sandbox / name).realpath
      raise '安装的源码目录超出工程范围' unless directory.to_s.start_with?("#{@root}/")

      snapshot = @sandbox / 'Local Podspecs' / "#{name}.podspec.json"
      if !snapshot.file? && !local_path
        # pod_path only locates a cached spec; specification_path can refresh the CDN.
        snapshot = indexed_spec(name, version)
      end
      raise "缺少已锁定版本 #{version} 的本地 podspec" unless snapshot&.file?

      spec = Pod::Specification.from_file(snapshot)
      raise "沙盒 podspec 版本不一致（#{spec.version} / #{version}）" unless spec.version.to_s == version
      raise 'podspec 未声明支持 iOS' unless spec.supported_on_platform?(:ios)

      specs = ([spec] + spec.recursive_subspecs).select do |part|
        @installed.fetch(name).include?(part.name) && selected_subspec?(name, part.name) && !legacy_ijk_subspec?(part.name) &&
          !part.non_library_specification? && part.supported_on_platform?(:ios)
      end
      accessors = specs.map { |part| Pod::Sandbox::FileAccessor.new(directory, part.consumer(:ios)) }
      consumers = accessors.map(&:spec_consumer)
      dependencies = consumers.flat_map(&:dependencies).map(&:name).uniq.sort
      dependencies.reject! { |dependency| dependency.split('/').first == name }
      minimum = specs.filter_map { |part| part.deployment_target(:ios)&.to_s }.max_by { |value| Gem::Version.new(value) }

      Input.new(
        pod: name, spec: spec, directory: directory, version: version,
        accessors: accessors, dependencies: dependencies, ios: minimum || '12.0'
      )
    end
  rescue Errno::ENOENT
    raise "沙盒缺少 #{name} 的已安装源码"
  end

  def indexed_spec(name, version)
    @sources.each do |source|
      location = source.pod_path(name) / version
      json = location / "#{name}.podspec.json"
      return json if json.file?

      ruby = location / "#{name}.podspec"
      return ruby if ruby.file?
    end
    nil
  end

  def owned_reference(input)
    pods = @root / 'JobsByPods'
    relative = input.directory.relative_path_from(pods).each_filename.to_a
    return unless relative.length == 1 && relative.first == "#{input.pod}@Pods"

    PackageReference.new(
      directory: input.directory, product: input.pod, ios: input.ios, owned_dependencies: [input.pod]
    )
  end

  def build_package(input)
    name = input.pod
    destination = @target / name
    dependencies = input.dependencies.map do |dependency|
      reference = package_for(dependency)
      raise "依赖 #{dependency} 无法本地适配（#{@issues[dependency]}）" unless reference

      reference
    end
    minimum = ([input.ios, '12.0'] + dependencies.map(&:ios)).max_by { |version| Gem::Version.new(version) }
    stage = package_files(input, destination, dependencies, minimum)
    write_package(destination, stage, input.version)

    PackageReference.new(
      directory: destination, product: input.spec.module_name, ios: minimum,
      owned_dependencies: dependencies.flat_map(&:owned_dependencies).uniq.sort
    )
  end

  def package_files(input, destination, dependencies, minimum)
    consumers = input.accessors.map(&:spec_consumer)
    raise '第三方包的 CocoaPods 构建阶段需要独立适配' if consumers.any? { |consumer| !consumer.script_phases.empty? }
    raise '不支持按源文件混用 ARC 与非 ARC 的第三方包' if consumers.any? { |consumer| consumer.requires_arc != true }

    source_paths = input.accessors.flat_map(&:source_files).uniq.sort
    source_files = source_paths.select { |path| CLANG_SOURCES.include?(path.extname) || path.extname == '.swift' }
    swift = source_files.any? { |path| path.extname == '.swift' }
    if swift && source_files.any? { |path| path.extname != '.swift' }
      raise '第三方包混用 Swift 与 C 系列源码，需要拆分 target'
    end

    binaries = input.accessors.flat_map(&:vendored_frameworks).uniq.sort
    if binaries.any? { |path| path.extname != '.xcframework' } || input.accessors.any? { |accessor| !accessor.vendored_libraries.empty? }
      raise '已安装的二进制产物不是可本地引用的 XCFramework'
    end
    if source_files.empty? && source_paths.none? { |path| path.extname == '.h' } && binaries.empty?
      raise '沙盒没有命中可编译源码、公开头文件或 XCFramework'
    end

    files = {}
    source_paths.each { |path| add_tree(files, "Target/Source/#{within_input(input, path)}", path) }
    stage_probe_headers(input, files, source_paths)
    resource_rules = stage_resources(input, files)
    collect_licenses(input, files)
    binary_targets = binaries.to_h do |path|
      relative = "Binaries/#{path.basename}"
      add_tree(files, relative, path)
      [path.basename('.xcframework').to_s, relative]
    end

    module_name = input.spec.module_name
    if source_files.empty? && !binary_targets.empty? && resource_rules.empty? && dependencies.empty?
      files['Package.swift'] = manifest(module_name, minimum, [], binary_targets, binary_targets.keys)
      return files
    end

    target_name = binary_targets.key?(module_name) ? "#{module_name}Adapter" : module_name
    entries = source_files.map { |path| "Source/#{within_input(input, path)}" }.sort
    if entries.empty?
      files['Target/Anchor.m'] = "// SwiftPM library target for the installed Pod.\n"
      entries = ['Anchor.m']
    end
    public_headers = swift ? [] : stage_headers(input, files, target_name, module_name)
    layout = target_manifest(input, destination, dependencies, entries, target_name, binary_targets, public_headers, resource_rules, swift)
    files['Package.swift'] = manifest(module_name, minimum, layout, binary_targets, [target_name])
    files
  end

  def stage_probe_headers(input, files, source_paths)
    source_paths.select { |path| path.extname == '.d' }.each do |path|
      relative = Pathname(within_input(input, path)).sub_ext('.h')
      Dir.mktmpdir('jobs-spm-dtrace') do |workspace|
        output = Pathname(workspace) / relative.basename
        _, error, status = Open3.capture3('/usr/sbin/dtrace', '-h', '-s', path.to_s, '-o', output.to_s)
        raise "无法为 #{path.basename} 生成 DTrace 头文件（#{error.lines.first.to_s.strip}）" unless status.success? && output.file?

        files["Target/Source/#{relative}"] = output.read
      end
    end
  end

  def within_input(input, path)
    relative = path.relative_path_from(input.directory).to_s
    physical = path.realpath.to_s
    if relative.start_with?('../') || !physical.start_with?("#{input.directory}/")
      raise 'podspec 中的源文件路径越出安装目录'
    end

    relative
  end

  def add_tree(files, relative, source)
    if source.directory?
      source.children.sort.each do |entry|
        next if entry.symlink? && !entry.exist?

        add_tree(files, "#{relative}/#{entry.basename}", entry)
      end
    elsif source.file?
      files[relative] = source
    end
  end

  def stage_resources(input, files)
    raw = input.accessors.flat_map(&:resources).uniq
    rules = normalized_resources(input, raw).map do |path|
      relative = within_input(input, path)
      add_tree(files, "Target/Assets/#{relative}", path)
      rule = path.extname == '.bundle' ? 'copy' : 'process'
      ".#{rule}(#{quoted("Assets/#{relative}")})"
    end

    named = Hash.new { |hash, name| hash[name] = [] }
    input.accessors.each { |accessor| accessor.resource_bundles.each { |name, paths| named[name].concat(paths) } }
    named.sort.each do |name, paths|
      raise '命名资源包的名称不能作为目录名' if name.include?('/') || name == '..'
      normalized_resources(input, paths).each do |path|
        within_input(input, path)
        destination = "Target/Bundles/#{name}.bundle/#{path.basename}"
        add_tree(files, destination, path)
      end
      rules << ".copy(#{quoted("Bundles/#{name}.bundle")})" unless paths.empty?
    end
    rules.uniq.sort
  end

  def normalized_resources(input, resources)
    candidates = resources.map do |path|
      parts = within_input(input, path).split('/')
      length = parts.index { |part| RESOURCE_CONTAINERS.include?(File.extname(part)) }
      length ? input.directory.join(*parts.take(length + 1)) : path
    end.uniq.sort

    candidates.reject { |path| candidates.any? { |parent| path.to_s.start_with?("#{parent}/") } }
  end

  def collect_licenses(input, files)
    names = input.directory.children.select { |path| path.basename.to_s.match?(/\A(?:license|licence|copying|notice)(?:\.|$)/i) }
    license = input.spec.license
    names << (input.directory / license[:file]) if license.is_a?(Hash) && license[:file]
    names.uniq.sort.select(&:file?).each do |path|
      within_input(input, path)
      files["Licenses/#{path.basename}"] = path
    end
    if names.empty? && license.is_a?(Hash) && license[:text]
      files['Licenses/LICENSE.txt'] = license[:text]
    end
  end

  def stage_headers(input, files, target_name, module_name)
    public_paths = input.accessors.flat_map(&:public_headers).uniq.sort.group_by { |path| path.basename.to_s }
    paths = (input.accessors.flat_map(&:headers) + public_paths.values.flatten).uniq.sort
    paths.group_by { |path| path.basename.to_s }.sort.each do |basename, choices|
      preferred = public_paths.fetch(basename, choices)
      path = preferred.min_by { |choice| [within_input(input, choice).count('/'), choice.to_s] }
      relative = within_input(input, path)
      include_line = "#pragma once\n#include #{quoted("../../Source/#{relative}")}\n"
      files["Target/Include/#{module_name}/#{basename}"] = include_line
      files["Target/Include/#{basename}"] = "#pragma once\n#include #{quoted("#{module_name}/#{basename}")}\n"
      if input.pod != module_name
        files["Target/Include/#{input.pod}/#{basename}"] = "#pragma once\n#include #{quoted("../#{module_name}/#{basename}")}\n"
      end
    end
    # CocoaPods resolves module-qualified Support headers even when a subspec keeps them out of its module.
    headers = public_paths.each_key.map { |basename| "    header #{quoted("#{module_name}/#{basename}")}" }
    files['Target/Include/module.modulemap'] = [
      "module #{target_name} {", *headers, '    export *', '}', ''
    ].join("\n")
    headers
  end

  def target_manifest(input, destination, dependencies, sources, target_name, binary_targets, public_headers, resource_rules, swift)
    references = dependencies.uniq { |reference| [reference.identity, reference.product] }
    products = references.map do |reference|
      ".product(name: #{quoted(reference.product)}, package: #{quoted(reference.identity)})"
    end + binary_targets.keys.map { |name| ".target(name: #{quoted(name)})" }

    fields = [
      "name: #{quoted(target_name)}",
      "dependencies: #{list(products, 16)}",
      'path: "Target"',
      "sources: #{list(sources.map { |source| quoted(source) }, 16)}"
    ]
    fields << "resources: #{list(resource_rules, 16)}" unless resource_rules.empty?
    if !swift
      fields << 'publicHeadersPath: "Include"'
      settings = clang_settings(input, public_headers)
      fields << "cSettings: #{list(settings, 16)}" unless settings.empty?
      fields << "cxxSettings: #{list(settings, 16)}" unless settings.empty? || sources.none? { |path| %w[.mm .cc .cpp .cxx .c++].include?(File.extname(path)) }
    end
    linker = linker_settings(input)
    fields << "linkerSettings: #{list(linker, 16)}" unless linker.empty?
    declaration = ".target(\n#{fields.map { |field| "            #{field}" }.join(",\n")}\n        )"

    [
      declaration,
      references.map { |reference| reference.declaration(relative_to: destination) }.uniq.sort,
      resource_rules.any? { |rule| rule.include?('.lproj') },
      cxx_standard(input)
    ]
  end

  def clang_settings(input, public_headers)
    headers = input.accessors.flat_map(&:headers)
    includes = headers.map { |path| "Source/#{File.dirname(within_input(input, path))}" }.uniq.sort
    includes << "Include/#{input.spec.module_name}" unless public_headers.empty?
    settings = includes.map { |path| ".headerSearchPath(#{quoted(path)})" }
    consumers = input.accessors.map(&:spec_consumer)
    defines = consumers.flat_map do |consumer|
      value = consumer.pod_target_xcconfig.fetch('GCC_PREPROCESSOR_DEFINITIONS', '')
      Shellwords.split(value)
    end.uniq
    defines.each do |setting|
      next unless setting.match?(/\A[A-Za-z_][A-Za-z_0-9]*(?:=[^$]+)?\z/)

      key, value = setting.split('=', 2)
      settings << (value ? ".define(#{quoted(key)}, to: #{quoted(value)})" : ".define(#{quoted(key)})")
    end
    flags = consumers.flat_map(&:compiler_flags).flat_map { |flags| Shellwords.split(flags) }.uniq
    if !flags.empty?
      settings << ".unsafeFlags(#{list(flags.map { |flag| quoted(flag) }, 20)})"
    end
    settings
  end

  def linker_settings(input)
    consumers = input.accessors.map(&:spec_consumer)
    frameworks = consumers.flat_map(&:frameworks).uniq.sort.map { |name| ".linkedFramework(#{quoted(name)})" }
    libraries = consumers.flat_map(&:libraries).uniq.sort.map { |name| ".linkedLibrary(#{quoted(name)})" }
    weak = consumers.flat_map(&:weak_frameworks).uniq.sort
    unless weak.empty?
      flags = weak.flat_map { |name| ['-weak_framework', name] }
      frameworks << ".unsafeFlags(#{list(flags.map { |flag| quoted(flag) }, 20)})"
    end
    frameworks + libraries
  end

  def cxx_standard(input)
    values = input.accessors.map { |accessor| accessor.spec_consumer.pod_target_xcconfig['CLANG_CXX_LANGUAGE_STANDARD'] }.compact.uniq
    raise '不能合并多种第三方 C++ 标准' if values.size > 1
    return if values.empty?

    value = values.first
    raise "不支持第三方 C++ 标准 #{value}" unless value.match?(/\A(?:gnu|c)\+\+(?:98|03|11|14|17|20)\z/)

    value.sub('gnu++', 'gnucxx').sub('c++', 'cxx')
  end

  def manifest(module_name, minimum, layout, binaries, targets)
    target, package_dependencies, localized, cxx = layout
    dependencies = Array(package_dependencies)
    declarations = [target].compact + binaries.map do |name, path|
      ".binaryTarget(name: #{quoted(name)}, path: #{quoted(path)})"
    end
    fields = [
      "name: #{quoted(module_name)}",
      "platforms: [.iOS(#{quoted(minimum)})]",
      "products: [.library(name: #{quoted(module_name)}, targets: [#{targets.map { |name| quoted(name) }.join(', ')}])]",
      "dependencies: #{list(dependencies, 8)}",
      "targets: #{list(declarations, 8)}"
    ]
    fields.insert(1, 'defaultLocalization: "en"') if localized
    fields << "cxxLanguageStandard: .#{cxx}" if cxx

    "// swift-tools-version: 5.9\n// Generated from the installed CocoaPods sandbox.\n" \
      "import PackageDescription\n\nlet package = Package(\n#{fields.map { |field| "    #{field}" }.join(",\n")}\n)\n"
  end

  def quoted(value)
    escaped = value.to_s.gsub(/["\\\p{Cc}]/) do |character|
      format('\\u{%x}', character.ord)
    end
    "\"#{escaped}\""
  end

  def list(entries, indentation)
    return '[]' if entries.empty?

    "[\n#{entries.map { |entry| "#{' ' * indentation}#{entry}" }.join(",\n")}\n#{' ' * (indentation - 4)}]"
  end

  def write_package(destination, files, version)
    prepare_cache_directory
    digest = Digest::SHA256.new
    files.sort.each do |path, value|
      hash = value.is_a?(Pathname) ? Digest::SHA256.file(value).hexdigest : Digest::SHA256.hexdigest(value)
      digest << path << "\0" << hash << "\n"
    end
    metadata = JSON.generate('version' => version, 'digest' => digest.hexdigest)
    marker = destination / MARKER
    if destination.exist? || destination.symlink?
      raise "拒绝覆盖现有本地包（#{destination.basename}）" if destination.symlink? || marker.symlink? || !marker.file?
      return if marker.read == metadata && files.keys.all? { |path| (destination / path).file? }
    end

    Dir.mktmpdir('.jobs-spm-stage-', @target) do |workspace|
      temporary = Pathname(workspace) / 'Package'
      temporary.mkdir
      files.each do |relative, value|
        path = temporary / relative
        path.dirname.mkpath
        value.is_a?(Pathname) ? FileUtils.copy_file(value, path, true) : path.write(value)
      end
      (temporary / MARKER).write(metadata)

      backup = Pathname(workspace) / 'Previous'
      destination.rename(backup) if destination.directory?
      begin
        temporary.rename(destination)
      rescue SystemCallError
        backup.rename(destination) if backup.directory? && !destination.exist?
        raise
      end
    end
  end

  def prepare_cache_directory
    @target.mkpath
    rules = @target / '.gitignore'
    rules.open(File::WRONLY | File::CREAT | File::EXCL) do |file|
      file.write("# Recreated from the installed CocoaPods sandbox.\n*\n!.gitignore\n")
    end
  rescue Errno::EEXIST
    # The project may already have its own ignore rules.
  end
end
