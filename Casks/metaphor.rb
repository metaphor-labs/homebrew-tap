cask "metaphor" do
  version "0.0.84"
  sha256 "da3c9e9cfccdde9350370f83e90f1820b390ffbabceed23bc23fedf9c8e51e95"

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
  depends_on macos: ">= :monterey"

  app "Metaphor.app"

  zap trash: [
    "~/Library/Application Support/dev.brainfish.metaphor",
    "~/Library/Caches/dev.brainfish.metaphor",
    "~/Library/Preferences/dev.brainfish.metaphor.plist",
    "~/Library/Saved Application State/dev.brainfish.metaphor.savedState",
    "~/Library/WebKit/dev.brainfish.metaphor",
  ]
end
