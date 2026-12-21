cask "antimatter" do
  version "0.11.0"
  sha256 "f8b0daa5db5ca711263f6f99d2884841e7c58d53f9cbd5de2f439394619b1773"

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
