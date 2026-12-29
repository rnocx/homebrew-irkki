cask "irkki-desktop-otr" do
  version "0.3.0"
  sha256 "693d516822ca090f5a7022b12017c689d80ce7fc8ec2bc425df43584bd3686a9"

  url "https://github.com/rnocx/irkki/releases/download/v#{version}/irkki-desktop-otr_#{version}_macos-universal.dmg",
      verified: "github.com/rnocx/irkki/"
  name "Irkki Desktop OTR"
  desc "Desktop IRC client with OTR and Signal support"
  homepage "https://rnocx.github.io/irkki/"

  conflicts_with cask: "irkki-desktop"
  depends_on macos: :tahoe

  app "Irkki.app"
end
