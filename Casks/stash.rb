cask "stash" do
  version "1.1.0"
  sha256 "e6569a4cd9de42fa68686300c1c28b3e53ba8f4181e245195da207ee313e3e12"

  url "https://github.com/xav-db/stash/releases/download/v#{version}/Stash-#{version}.dmg"
  name "Stash"
  desc "Keyboard-driven clipboard manager with pins and 1Password integration"
  homepage "https://github.com/xav-db/stash"

  depends_on macos: :tahoe

  app "Stash.app"

  uninstall quit: "app.stash.Stash"

  # Pinned secrets live in the login Keychain under this service.
  zap script: {
        executable: "/bin/sh",
        args:       ["-c", "while /usr/bin/security delete-generic-password -s app.stash.Stash.pins >/dev/null 2>&1; do :; done"],
      },
      trash:  [
    "~/Library/Application Support/Stash",
    "~/Library/Preferences/app.stash.Stash.plist",
  ]
end
