cask "irkki-desktop-otr" do
  version "0.4.1"
  sha256 "bdb2d870a7c2e54fc999e3ebf8966bb0bb71ee4780fd00bc8fea405afa64b83c"

  url "https://github.com/rnocx/irkki/releases/download/v#{version}/irkki-desktop-otr_#{version}_macos-universal.dmg"
  name "Irkki Desktop OTR"
  desc "Desktop IRC client with OTR and Signal support"
  homepage "https://github.com/rnocx/irkki"

  conflicts_with cask: "irkki-desktop"
  depends_on macos: :tahoe

  app "Irkki.app"
end
