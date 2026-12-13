cask "adi2-remote" do
  version "2.2"

  url "https://www.rme-audio.de/downloads/adi2remote_mac.zip"
  sha256 "ba87eb82cd8f52aa019a75fbf5c7a4c8650149795e9b2645a00f6334e75e5c95"

  name "RME ADI2 series Remote"
  desc "RME ADI2 remote control application"
  homepage "https://rme-audio.de/"

  depends_on :macos

  pkg "ADI2Remote_#{version.no_dots}.pkg"

  uninstall quit:    [
              "de.rme-audio.ADI-2-Remote"
            ],
            pkgutil: "de.rme-audio.ADI-2-Remote"

  zap trash: [
    "~/Library/Application Support/adi2Remote",
    "~/Library/Preferences/de.rme-audio.ADI-2-Remote.plist",
    "~/Library/Logs/TotalMixFX",
    "~/Library/Caches/com.apple.helpd/Generated/de.rme-audio.adi2remote.help*"
  ]
end