cask "odysseusclient" do
  version "1.1.0"
  sha256 "7475c0c430f5e434e06da88163fe10159eaa575d2fdbc054c0dd01aa3e07307d"

  url "https://github.com/rbc33/OdysseusClient/releases/download/v#{version}/Odysseus.dmg"
  name "Odysseus"
  desc "Native macOS client for a self-hosted Odysseus AI workspace"
  homepage "https://github.com/rbc33/OdysseusClient"

  depends_on macos: ">= :sonoma"

  app "Odysseus.app"

  # Firma ad-hoc (sin notarizar): quitar la cuarentena para que Gatekeeper la abra
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Odysseus.app"]
  end

  zap trash: [
    "~/Library/Preferences/com.rbc33.odysseus.mac.plist",
    "~/Library/WebKit/com.rbc33.odysseus.mac",
    "~/Library/Caches/com.rbc33.odysseus.mac",
    "~/Library/HTTPStorages/com.rbc33.odysseus.mac",
  ]
end
