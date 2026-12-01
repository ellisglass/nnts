cask "nnts" do
  version "1.1.0"
  sha256 "463cbe1342c95d9822481b7edf80b05743b2340660fc1ecc279a3f5a5639a5d7"

  url "https://github.com/ellisglass/nnts/releases/download/v#{version}/NNTS.dmg"
  name "NNTS"
  desc "Driverless caps lock remote for Chrome/Brave profiles, first-letter app switching & Copy-on-Select"
  homepage "https://ellisglass.github.io/nnts/"

  depends_on macos: :sonoma

  app "NNTS.app"

  caveats <<~EOS
    NNTS #{version} ships locally signed without paid Apple Developer notarization.
    On first launch, clear quarantine or right-click /Applications/NNTS.app -> Open:
      xattr -cr /Applications/NNTS.app
  EOS

  zap trash: [
    "~/Library/Application Support/com.almosteleven.nnts",
    "~/Library/Caches/com.almosteleven.nnts",
    "~/Library/Preferences/com.almosteleven.nnts.plist",
  ]
end
