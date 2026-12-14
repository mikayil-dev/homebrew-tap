cask "buchlio" do
  version "2.1.0"
  sha256 "d3730a83795bcf110619555480bf390009fb0b25f90261a5765bdc2b1e6faf80"

  url "https://buchlio.de/updates/Buchlio-#{version}-macOS.dmg"
  name "Buchlio"
  desc "Receipts, income, expenses and invoices, organised locally"
  homepage "https://buchlio.de/"

  livecheck do
    url "https://buchlio.de/updates/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Buchlio.app"

  zap trash: [
    "~/Library/Application Support/de.buchlio.organizer",
    "~/Library/Caches/de.buchlio.organizer",
    "~/Library/Preferences/de.buchlio.organizer.plist",
    "~/Library/WebKit/de.buchlio.organizer",
  ]
end
