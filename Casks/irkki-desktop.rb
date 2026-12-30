cask "irkki-desktop" do
  version "0.4.1"
  sha256 "a9ba40378b63f2aef1d64738feafa83a35f251643b530a44367f35bfa863475c"

  url "https://github.com/rnocx/irkki/releases/download/v#{version}/irkki-desktop_#{version}_macos-universal.dmg"
  name "Irkki Desktop"
  desc "Desktop IRC client"
  homepage "https://github.com/rnocx/irkki"

  conflicts_with cask: "irkki-desktop-otr"
  depends_on macos: :tahoe

  app "Irkki.app"
end
