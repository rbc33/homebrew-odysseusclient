cask "odysseusclient" do
  version "1.1.2"
  sha256 "ff2ca55a5cb0ed8112c4633b751fa3e587147bc15026ddc2b488e486e8cd27d4"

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
