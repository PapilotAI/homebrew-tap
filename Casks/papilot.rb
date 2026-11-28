cask "papilot" do
  arch arm: "arm64", intel: "x64"

  version "0.15.0"
  sha256 arm:   "4dec0801d7b6939d8f1baba0675180f0086282412c7c4644b5931d94b844f641",
         intel: "a78b52527b046cd35ed4bfa96e9e6fe16f4f27089bec00cebdb3793cc3bba853"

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
