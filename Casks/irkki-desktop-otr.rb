cask "irkki-desktop-otr" do
  version "0.5.0"
  sha256 "3bc214d09b8d568436764d46c7ea87b58fe99adb4f22527f214568bea509eba1"

  url "https://github.com/rnocx/irkki/releases/download/v#{version}/irkki-desktop-otr_#{version}_macos-universal.dmg"
  name "Irkki Desktop OTR"
  desc "Desktop IRC client with OTR and Signal support"
  homepage "https://github.com/rnocx/irkki"

  conflicts_with cask: "irkki-desktop"
  depends_on macos: :tahoe

  app "Irkki.app"
end
