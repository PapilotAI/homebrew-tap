cask "papilot" do
  arch arm: "arm64", intel: "x64"

  version "0.14.1"
  sha256 arm:   "16e604291296447d1c7ebebcb4ed4931dc67e2c76efba1128cafa8ea336618bd",
         intel: "4ab3557a5233b6267ac7d38ffd8c57f5a9f98ab721ade5e8755a62dedc135f02"

  url "https://github.com/PapilotAI/papilot/releases/download/v#{version}/Papilot-#{version}-mac-#{arch}.dmg",
      verified: "github.com/PapilotAI/papilot/"
  name "Papilot"
  desc "AI LaTeX editor for annotating PDFs and reviewing typeset diffs"
  homepage "https://papilot.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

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
