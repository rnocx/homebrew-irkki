cask "irkki-desktop" do
  version "0.3.0"
  sha256 "5bf6a05a3ce1970ca0e081424f0934e11441e0d1b1775e4090d9791fd18369c1"

  url "https://github.com/rnocx/irkki/releases/download/v#{version}/irkki-desktop_#{version}_macos-universal.dmg"
  name "Irkki Desktop"
  desc "Desktop IRC client"
  homepage "https://github.com/rnocx/irkki"

  conflicts_with cask: "irkki-desktop-otr"
  depends_on macos: :tahoe

  app "Irkki.app"
end
