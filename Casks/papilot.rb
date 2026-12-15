cask "papilot" do
  arch arm: "arm64", intel: "x64"

  version "0.17.2"
  sha256 arm:   "1213e7c7dbe30cf025ccfcee01f04e63a4958639a933ef15fcbf481c58a72607",
         intel: "7e28a62c66fe9dfd94a37a86e5bda71ccdf0ca18d8fdfc8523dd7e40f14ff5ba"

  url "https://github.com/PapilotAI/papilot/releases/download/v#{version}/Papilot-#{version}-mac-#{arch}.dmg"
  name "Papilot"
  desc "AI LaTeX editor for annotating PDFs and reviewing typeset diffs"
  homepage "https://papilot.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Papilot.app"

  zap trash: [
    "~/Library/Application Support/Papilot",
    "~/Library/Logs/Papilot",
    "~/Library/Preferences/ai.papilot.desktop.plist",
    "~/Library/Saved Application State/ai.papilot.desktop.savedState",
  ]

  caveats <<~EOS
    Papilot macOS builds are currently ad hoc signed (not notarized with an Apple Developer ID).
    If macOS Gatekeeper blocks the first launch, allow it in System Settings -> Privacy & Security,
    or run:
      xattr -dr com.apple.quarantine "/Applications/Papilot.app"
  EOS
end
