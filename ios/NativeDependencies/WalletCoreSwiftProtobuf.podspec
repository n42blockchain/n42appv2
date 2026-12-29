# Official release binaries and SHA-256 from the 4.11.2 Package.swift asset.
# CocoaPods trunk does not publish this release; keep the existing pod identity.
Pod::Spec.new do |s|
  s.name = 'WalletCoreSwiftProtobuf'
  s.module_name = 'WalletCoreSwiftProtobuf'
  s.version = '4.11.2'
  s.summary = 'Official WalletCore 4.11.2 binary distribution'
  s.homepage = 'https://github.com/trustwallet/wallet-core'
  s.license = { :type => 'BSD-3-Clause' }
  s.author = 'Trust Wallet'
  s.source = { :http => 'https://github.com/trustwallet/wallet-core/releases/download/4.11.2/WalletCoreSwiftProtobuf.xcframework.zip',
               :sha256 => '032c33e682cdd19850d19c4f0525b920c2e0f411fa52f1f36855d707533efb12' }
  s.ios.deployment_target = '15.0'
  s.swift_version = '5.0'
  s.vendored_frameworks = 'WalletCoreSwiftProtobuf.xcframework'
  s.libraries = 'c++'
end
