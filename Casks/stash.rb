cask "stash" do
  version "1.0.0"
  sha256 "4cd6043a1e971c2a02e3305ba55559355fc68ac93816e4c2195b27461ba0a7f0"

  url "https://github.com/xav-db/stash/releases/download/v#{version}/Stash-#{version}.dmg"
  name "Stash"
  desc "Keyboard-driven clipboard manager with pins and 1Password integration"
  homepage "https://github.com/xav-db/stash"

  depends_on macos: ">= :tahoe"

  app "Stash.app"

  uninstall quit: "app.stash.Stash"

  zap trash: [
    "~/Library/Application Support/Stash",
    "~/Library/Preferences/app.stash.Stash.plist",
  ]
end
