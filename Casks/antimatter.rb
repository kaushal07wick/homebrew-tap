cask "antimatter" do
  version "0.11.1"
  sha256 "93dd96d7439e323bfa6731f5d76b526e81eca5395fabae7f77077488f03f8e51"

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
