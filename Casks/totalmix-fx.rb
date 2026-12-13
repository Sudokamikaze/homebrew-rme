cask "totalmix-fx" do
  version "2.10"

  url "https://rme-audio.de/downloads/tmfx_#{version.no_dots}_1991_mac.zip"
  sha256 "5cf2e865fbb34a2ba8afa47cacc8d90d94a136abe38fab18781ad5a7111b4a38"

  name "RME TotalMix FX"
  desc "RME audio mixer for RME audio interfaces"
  homepage "https://rme-audio.de/"

  depends_on :macos

  pkg "TMInstaller_#{version.no_dots}.pkg"

  uninstall quit:    [
              "de.rme-audio.TotalmixFX"
            ],
            pkgutil: "de.rme-audio.TotalmixFX"

  zap trash: [
    "~/Library/Application Support/RME TotalMix FX"
  ]
end
