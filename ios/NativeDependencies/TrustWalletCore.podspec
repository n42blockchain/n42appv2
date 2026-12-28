# Official release binaries and SHA-256 from the 4.11.2 Package.swift asset.
# CocoaPods trunk does not publish this release; keep the existing pod identity.
Pod::Spec.new do |s|
  s.name = 'TrustWalletCore'
  s.module_name = 'WalletCore'
  s.version = '4.11.2'
  s.summary = 'Official WalletCore 4.11.2 binary distribution'
  s.homepage = 'https://github.com/trustwallet/wallet-core'
  s.license = { :type => 'Apache-2.0' }
  s.author = 'Trust Wallet'
  s.source = { :http => 'https://github.com/trustwallet/wallet-core/releases/download/4.11.2/WalletCore.xcframework.zip',
               :sha256 => '985c21c656f5543e33eb075ad4c05b065ab885f8788edd1446c55343bb24833e' }
  s.ios.deployment_target = '15.0'
  s.swift_version = '5.0'
  s.vendored_frameworks = 'WalletCore.xcframework'
  s.libraries = 'c++'
  s.dependency 'WalletCoreSwiftProtobuf', '= 4.11.2'
end
