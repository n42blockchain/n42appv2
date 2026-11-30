# Official release binaries and SHA-256 from the 4.10.0 Package.swift asset.
# CocoaPods trunk does not publish this release; keep the existing pod identity.
Pod::Spec.new do |s|
  s.name = 'TrustWalletCore'
  s.module_name = 'WalletCore'
  s.version = '4.10.0'
  s.summary = 'Official WalletCore 4.10.0 binary distribution'
  s.homepage = 'https://github.com/trustwallet/wallet-core'
  s.license = { :type => 'Apache-2.0' }
  s.author = 'Trust Wallet'
  s.source = { :http => 'https://github.com/trustwallet/wallet-core/releases/download/4.10.0/WalletCore.xcframework.zip',
               :sha256 => 'edd5dc6d32ae674252c5f4f016939d325d0618afa30c278f71b47b3d93c97293' }
  s.ios.deployment_target = '15.0'
  s.swift_version = '5.0'
  s.vendored_frameworks = 'WalletCore.xcframework'
  s.libraries = 'c++'
  s.dependency 'WalletCoreSwiftProtobuf', '= 4.10.0'
end
