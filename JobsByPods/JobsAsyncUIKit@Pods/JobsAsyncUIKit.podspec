require_relative 'JobsPodspecKit'

Pod::Spec.new do |spec|
  spec.name = 'JobsAsyncUIKit'
  spec.version = '0.1.0'
  spec.summary = '异步准备文本、图片与图形内容的 UIKit 宿主'
  spec.homepage = 'https://github.com/JobsKits/JobsBaseConfig'
  spec.license = { :type => 'MIT', :file => '../../LICENSE' }
  spec.author = 'Jobs'
  spec.source = { :path => '.' }
  spec.ios.deployment_target = '15.6'
  spec.swift_version = '5.0'
  spec.source_files = 'Core/**/*.swift'
  spec.frameworks = [
    'UIKit',
    'AVKit',
    'CoreGraphics',
    'CoreText',
    'ImageIO',
  ]
  JobsPodspecKitForJobsAsyncUIKit.apply_standard_exclude_files(spec)
  JobsPodspecKitForJobsAsyncUIKit.apply_standard_xcconfig(spec)
  spec.pod_target_xcconfig = spec.attributes_hash.fetch('pod_target_xcconfig').merge(
    'SWIFT_DEFAULT_ACTOR_ISOLATION' => 'nonisolated',
    'SWIFT_STRICT_CONCURRENCY' => 'complete'
  )

  spec.test_spec 'Stability' do |test_spec|
    test_spec.source_files = 'Tests/**/*Tests.swift'
    test_spec.exclude_files = []
    test_spec.frameworks = 'XCTest'
    test_spec.ios.deployment_target = '15.6'
  end
end
