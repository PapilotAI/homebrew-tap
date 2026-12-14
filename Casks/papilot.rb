cask "papilot" do
  arch arm: "arm64", intel: "x64"

  version "0.17.1"
  sha256 arm:   "fc777351cce6ac157bbcc6b15da27fdf053cc0958865a1fd2ee83de21268a24e",
         intel: "837f5a9e82599036015afb8f47062fc96a4dc5426258417581daabb3176cb5d4"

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
