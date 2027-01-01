cask "irkki-desktop" do
  version "0.5.0"
  sha256 "f5f49520065780789f964d4b428e21785377dc80707d846cb501ca2430aec80f"

  url "https://github.com/rnocx/irkki/releases/download/v#{version}/irkki-desktop_#{version}_macos-universal.dmg"
  name "Irkki Desktop"
  desc "Desktop IRC client"
  homepage "https://github.com/rnocx/irkki"

  conflicts_with cask: "irkki-desktop-otr"
  depends_on macos: :tahoe

  app "Irkki.app"
end
