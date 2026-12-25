cask "metaphor" do
  version "0.0.85"
  sha256 "aa2f24a1c21e9066ec83a2a9ac07c5e9d9f5e87fe903a07e470e59c7be3ec005"

  url "https://github.com/metaphor-labs/metaphor-desktop/releases/download/desktop-v#{version}/Metaphor_#{version}_aarch64.dmg"
  name "Metaphor"
  desc "Human-controlled agentic coding IDE"
  homepage "https://metaphor.sh/"

  livecheck do
    url "https://github.com/metaphor-labs/metaphor-desktop"
    regex(/desktop-v(\d+(?:\.\d+)+)/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Metaphor.app"

  zap trash: [
    "~/Library/Application Support/dev.brainfish.metaphor",
    "~/Library/Caches/dev.brainfish.metaphor",
    "~/Library/Preferences/dev.brainfish.metaphor.plist",
    "~/Library/Saved Application State/dev.brainfish.metaphor.savedState",
    "~/Library/WebKit/dev.brainfish.metaphor",
  ]
end
