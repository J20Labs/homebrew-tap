cask "nubonotch" do
  version "2.0.0"
  sha256 "2512245ab59920cfbe816b02f11df6ad2af872912177490bd1e0a99774b939c7"

  url "https://download.j20.dev/pulpit-manager/v#{version}/NuboNotch-#{version}.dmg"
  name "NuboNotch"
  desc "Notch hub with clipboard history, file shelf and media controls"
  homepage "https://nubonotch.j20.dev/"

  livecheck do
    url "https://download.j20.dev/pulpit-manager/appcast.json"
    strategy :json do |json|
      json["shortVersion"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "NuboNotch.app"

  zap trash: [
    "~/Library/Application Support/PulpitManager",
    "~/Library/Caches/dev.j20.pulpitmanager",
    "~/Library/HTTPStorages/dev.j20.pulpitmanager",
    "~/Library/Preferences/dev.j20.pulpitmanager.plist",
    "~/Library/WebKit/dev.j20.pulpitmanager",
  ]
end
