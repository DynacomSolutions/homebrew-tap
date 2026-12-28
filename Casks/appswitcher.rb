cask "appswitcher" do
  version "0.2.29"
  sha256 "8c63f855bc6d543668a49c8ec89a1770550817e34c8034ba3f960a2a081effde"

  url "https://dynacom.studio/download/appswitcher/releases/957277540/AppSwitcher-#{version}.dmg",
      verified: "dynacom.studio/download/appswitcher/"
  name "AppSwitcher"
  desc "Multi-level, customisable Alt+Tab switcher for macOS"
  homepage "https://dynacom.solutions/software/appswitcher"

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "AppSwitcher.app"

  zap trash: [
    "~/Library/Application Support/com.dynacom.appswitcher",
    "~/Library/Preferences/com.dynacom.appswitcher.plist",
  ]
end
