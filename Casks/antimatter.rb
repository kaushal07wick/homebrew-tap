cask "antimatter" do
  version "0.11.2"
  sha256 "29d0e13bf7b62bbb982d9485e4d66830780f605c16a492fdb65d02a5f0f82b5d"

  url "https://github.com/kaushal07wick/antimatter-releases/releases/download/v#{version}/Antimatter-#{version}-arm64.dmg"
  name "Antimatter"
  desc "Native terminal workspace with browser tiles and SSH"
  homepage "https://github.com/kaushal07wick/antimatter-releases"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Antimatter.app"

  caveats <<~EOS
    Save terminal work and quit Antimatter before upgrading.
    This build is not Apple-notarized. If macOS blocks your trusted download,
    open System Settings > Privacy & Security > Open Anyway after first launch.
  EOS
end
