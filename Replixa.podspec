# Replixa iOS SDK: CocoaPods spec for the closed binary. The CocoaPods trunk is read-only since December 2026, so this
# spec is not published there; use it with
#   pod 'Replixa', :podspec => 'https://raw.githubusercontent.com/replixaio/replixa-ios-sdk/<version>/Replixa.podspec'
#
# Release-managed: `s.version` and `:sha256` are set by the release for every version (sha256 of
# Replixa-<version>.xcframework.zip, the same zip Swift Package Manager uses). Do not edit them by hand.
Pod::Spec.new do |s|
  s.name                = 'Replixa'
  s.version             = '1.0.1'
  s.summary             = 'Replixa in-app customer chat for iOS.'
  s.description         = 'In-app customer chat connected to your Replixa workspace. Closed binary framework ' \
                          '(Replixa.xcframework) under the Replixa SDK License.'
  s.homepage            = 'https://github.com/replixaio/replixa-ios-sdk'
  s.documentation_url   = 'https://github.com/replixaio/replixa-ios-sdk/tree/main/docs'
  s.license             = { :type => 'Commercial', :file => 'LICENSE' }
  s.author              = { 'Replixa FZE' => 'support@replixa.io' }
  s.platform            = :ios, '16.0'
  s.swift_versions      = ['6.0']
  s.source              = {
    :http   => "https://github.com/replixaio/replixa-ios-sdk/releases/download/#{s.version}/Replixa-#{s.version}.xcframework.zip",
    :sha256 => '685a340d132a996c4d46afb21923541fbaa6d3389cbfe39dd72e6cafa5d3bd5d'
  }
  s.vendored_frameworks = 'Replixa.xcframework'
  s.frameworks          = 'Foundation', 'Security', 'Network', 'SwiftUI', 'UIKit', 'WebKit', 'PhotosUI',
                          'UniformTypeIdentifiers'
end
