Pod::Spec.new do |s|
  s.name          = "Sovgate"
  s.version       = "0.0.1"
  s.summary       = "Official Sovgate iOS SDK. Coming soon."
  s.description   = "Official Sovgate iOS SDK. Coming soon. This first release reads a Sovgate API key's kind and mode."
  s.homepage      = "https://sovgate.com"
  s.license       = { :type => "MIT", :file => "LICENSE" }
  s.author        = { "Sovgate, Inc." => "support@sovgate.com" }
  s.source        = { :git => "https://github.com/Sovgate/sovgate-ios.git", :tag => s.version.to_s }
  s.ios.deployment_target = "13.0"
  s.swift_versions = ["5.9"]
  s.source_files  = "Sources/Sovgate/**/*.swift"
end
