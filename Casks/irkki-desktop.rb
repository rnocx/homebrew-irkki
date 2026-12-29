cask "irkki-desktop" do
  version "0.4.0"
  sha256 "6bd7a38a5233b5a098043ee0b255abe00aba3a2b533400ff882ec28ad4035750"

  url "https://github.com/rnocx/irkki/releases/download/v#{version}/irkki-desktop_#{version}_macos-universal.dmg"
  name "Irkki Desktop"
  desc "Desktop IRC client"
  homepage "https://github.com/rnocx/irkki"

  conflicts_with cask: "irkki-desktop-otr"
  depends_on macos: :tahoe

  app "Irkki.app"
end
