cask "odysseusclient" do
  version "1.1.1"
  sha256 "422d5fb098f3f257353a92ecb962f32b8519b0f4b0165bca266b3f40d66ab6fb"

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
