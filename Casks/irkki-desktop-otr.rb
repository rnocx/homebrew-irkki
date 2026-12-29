cask "irkki-desktop-otr" do
  version "0.4.0"
  sha256 "e009e1756d79a16251868ff02fc87fb787b1bdb4c735fc56e3242fa9aacd1385"

  url "https://github.com/rnocx/irkki/releases/download/v#{version}/irkki-desktop-otr_#{version}_macos-universal.dmg"
  name "Irkki Desktop OTR"
  desc "Desktop IRC client with OTR and Signal support"
  homepage "https://github.com/rnocx/irkki"

  conflicts_with cask: "irkki-desktop"
  depends_on macos: :tahoe

  app "Irkki.app"
end
