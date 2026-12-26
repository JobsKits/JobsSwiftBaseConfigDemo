Pod::Spec.new do |spec|
  spec.name          = 'JobsCallKit'
  spec.version       = '1.0.0'
  spec.summary       = '系统来电、VoIP 推送和业务通话状态协调。'
  spec.description   = '在同一通话 UUID 下协调来电上报、接听、结束、音频会话和 VoIP 设备令牌。'
  spec.homepage      = 'https://github.com/JobsKits'
  spec.license       = { :type => 'MIT', :file => 'LICENSE' }
  spec.author        = { 'Jobs' => 'lg295060456@gmail.com' }
  spec.platform      = :ios, '14.0'
  spec.swift_version = '5.0'
  spec.source        = { :path => '.' }
  spec.source_files  = 'Core/**/*.swift'
  spec.frameworks    = ['Foundation', 'CallKit', 'PushKit', 'AVFAudio']

  spec.test_spec 'Stability' do |test_spec|
    test_spec.source_files = 'Tests/**/*Tests.swift'
    test_spec.frameworks = 'XCTest'
    test_spec.ios.deployment_target = '15.6'
  end
end
