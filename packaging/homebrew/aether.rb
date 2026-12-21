# Homebrew cask template, filled at release: the Release workflow sets `version`
# and `sha256` (the SHA-256 of Aether-macOS.dmg as listed in SHA256SUMS) and
# attaches the filled aether.rb to the release. The zero placeholder below
# never matches a real download, so an unfilled cask fails closed.
cask "aether" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/KushalxYadav/aether-2a/releases/download/v#{version}/Aether-macOS.dmg",
      verified: "github.com/KushalxYadav/aether-2a/"
  name "Aether"
  desc "Open-source voice and screen agent that clicks and types in your apps"
  homepage "https://aether.run/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Aether.app"

  zap trash: [
    "~/.config/aether",
    "~/.aether",
    "~/Library/Application Support/Aether",
    "~/Library/Logs/Aether",
    "~/Library/Preferences/ai.aether.app.plist",
  ]

  caveats <<~EOS
    Aether is not notarized yet. The first time you open it, macOS blocks it:
    open System Settings > Privacy & Security and click Open Anyway.
  EOS
end
