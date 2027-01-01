cask "irkki-desktop" do
  version "0.6.0"
  sha256 "3326a9136000b1abc9f21a279cecff30076d413d626390902337586b9e477982"

  url "https://github.com/rnocx/irkki/releases/download/v#{version}/irkki-desktop_#{version}_macos-universal.dmg"
  name "Irkki Desktop"
  desc "Desktop IRC client"
  homepage "https://github.com/rnocx/irkki"

  conflicts_with cask: "irkki-desktop-otr"
  depends_on macos: :tahoe

  app "Irkki.app"
end
