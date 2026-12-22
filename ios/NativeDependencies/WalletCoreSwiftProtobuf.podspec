# Official release binaries and SHA-256 from the 4.10.0 Package.swift asset.
# CocoaPods trunk does not publish this release; keep the existing pod identity.
Pod::Spec.new do |s|
  s.name = 'WalletCoreSwiftProtobuf'
  s.module_name = 'WalletCoreSwiftProtobuf'
  s.version = '4.10.0'
  s.summary = 'Official WalletCore 4.10.0 binary distribution'
  s.homepage = 'https://github.com/trustwallet/wallet-core'
  s.license = { :type => 'BSD-3-Clause' }
  s.author = 'Trust Wallet'
  s.source = { :http => 'https://github.com/trustwallet/wallet-core/releases/download/4.10.0/WalletCoreSwiftProtobuf.xcframework.zip',
               :sha256 => '246a72cd03d4c470cc17b3e71be686e495fc40224baa3361ccfe6bae9c890f9f' }
  s.ios.deployment_target = '15.0'
  s.swift_version = '5.0'
  s.vendored_frameworks = 'WalletCoreSwiftProtobuf.xcframework'
  s.libraries = 'c++'
end
