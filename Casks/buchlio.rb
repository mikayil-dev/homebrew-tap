cask "buchlio" do
  version "2.0.0"
  sha256 "dee37fb94eaa911826b266216e183203931437f192381f4698c2b48d2f286321"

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
