cask "metaphor" do
  version "0.0.86"
  sha256 "b741650198ce0b8530a78fae366b88a8616f0cf3e69554aa45db92629c4fccae"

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
