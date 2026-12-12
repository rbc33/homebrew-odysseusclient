cask "odysseusclient" do
  version "1.1.3"
  sha256 "042b9ba916463ac44985e3b0be38866c9ff3316d70f2b3a3c620f834e35342c8"

  url "https://github.com/rbc33/OdysseusClient/releases/download/v#{version}/Odysseus.dmg"
  name "Odysseus"
  desc "Native macOS client for a self-hosted Odysseus AI workspace"
  homepage "https://github.com/rbc33/OdysseusClient"

  depends_on macos: :sonoma

  app "Odysseus.app"

  # Firma ad-hoc (sin notarizar): quitar la cuarentena para que Gatekeeper la abra
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Odysseus.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Preferences/com.rbc33.odysseus.mac.plist",
    "~/Library/WebKit/com.rbc33.odysseus.mac",
    "~/Library/Caches/com.rbc33.odysseus.mac",
    "~/Library/HTTPStorages/com.rbc33.odysseus.mac",
  ]
end
