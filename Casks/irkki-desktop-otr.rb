cask "irkki-desktop-otr" do
  version "0.6.0"
  sha256 "3326a9136000b1abc9f21a279cecff30076d413d626390902337586b9e477982"

  url "https://github.com/rnocx/irkki/releases/download/v#{version}/irkki-desktop_#{version}_macos-universal.dmg"
  name "Irkki Desktop OTR"
  desc "Desktop IRC client with OTR support"
  homepage "https://github.com/rnocx/irkki"

  deprecate! date: "2027-01-01", because: "is now part of irkki-desktop"

  conflicts_with cask: "irkki-desktop"
  depends_on macos: :tahoe

  app "Irkki.app"

  caveats <<~EOS
    This is the same app as irkki-desktop. To switch:
      brew uninstall --cask irkki-desktop-otr
      brew install --cask rnocx/irkki/irkki-desktop
  EOS
end
