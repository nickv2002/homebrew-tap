cask "transmission-remote" do
  version "2026.12.30.1"
  sha256 "f2e3caa27a39dbba15ddf408f13b782b6d745aecd36f0e3538b249c932f6a273"

  url "https://github.com/nickv2002/Transmission-Remote-MacOS/releases/download/v#{version}/Transmission.Remote-#{version}.zip"
  name "Transmission Remote"
  desc "Native remote control for Transmission BitTorrent servers"
  homepage "https://github.com/nickv2002/Transmission-Remote-MacOS"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Transmission Remote.app"

  zap trash: [
    "~/Library/Application Support/Transmission Remote",
    "~/Library/Caches/com.nickvance.transmission-remote-mac",
    "~/Library/HTTPStorages/com.nickvance.transmission-remote-mac",
    "~/Library/Preferences/com.nickvance.transmission-remote-mac.plist",
    "~/Library/Saved Application State/com.nickvance.transmission-remote-mac.savedState",
  ]
end
