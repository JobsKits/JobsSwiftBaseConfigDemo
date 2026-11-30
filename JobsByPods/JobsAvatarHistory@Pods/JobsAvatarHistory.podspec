Pod::Spec.new do |spec|
  spec.name          = 'JobsAvatarHistory'
  spec.version       = '0.0.1'
  spec.summary       = 'Pull-to-expand UIKit avatar history.'
  spec.description   = 'A table header with interactive avatar expansion, paged history and per-image deletion actions.'
  spec.homepage      = 'https://example.local/JobsAvatarHistory'
  spec.license       = { :type => 'MIT', :file => 'LICENSE' }
  spec.author        = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform      = :ios, '15.0'
  spec.swift_version = '5.0'
  spec.source        = { :path => '.' }
  spec.source_files  = 'Core/**/*.swift'
  spec.frameworks    = ['UIKit', 'AVFoundation']
  spec.dependency 'BMPlayer'
  spec.dependency 'SnapKit'
  spec.dependency 'JobsSwiftDSL'
  spec.dependency 'JobsByUIKit'
  spec.dependency 'JobsSwiftTimer'
  spec.dependency 'JobsPhotoSourceSheet'

  spec.test_spec 'Stability' do |test_spec|
    test_spec.source_files = 'Tests/**/*Tests.swift'
    test_spec.exclude_files = []
    test_spec.frameworks = 'XCTest'
    test_spec.ios.deployment_target = '15.6'
  end
end
