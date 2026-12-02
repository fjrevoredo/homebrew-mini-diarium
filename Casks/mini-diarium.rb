cask "mini-diarium" do
  version "0.9.0"
  sha256 "a74c35cc88ae1fc3c8085fdd620f08249f24eb90cc12a6a2616de342af4bedbe"

  url "https://github.com/fjrevoredo/mini-diarium/releases/download/v#{version}/Mini-Diarium-#{version}-macos.dmg",
      verified: "github.com/fjrevoredo/mini-diarium/"

  name "Fenmark"
  desc "Encrypted, local-first journaling app"
  homepage "https://fenmark.app"

  app "Fenmark.app"

  caveats <<~EOS
    Fenmark is not code-signed. On first launch, macOS Gatekeeper
    may show a "damaged and can't be opened" error.

    To fix this, run the following command in Terminal:
      xattr -cr "/Applications/Fenmark.app"

    Then open the app normally.
  EOS

  zap trash: [
    "~/Library/Application Support/Mini Diarium",
    "~/Library/Preferences/com.mini-diarium.plist",
    "~/Library/Logs/Mini Diarium",
  ]
end
