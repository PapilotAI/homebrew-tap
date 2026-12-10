cask "papilot" do
  arch arm: "arm64", intel: "x64"

  version "0.16.0"
  sha256 arm:   "87029f5515f811af0e36505162244c5cdaf1098bc137fb1896c9ec80f31dffd1",
         intel: "2e132295e6fd26db085b4823147409e1da22bf1e7de4337d4fd0dc5d365578fd"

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
