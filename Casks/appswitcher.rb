cask "appswitcher" do
  version "0.2.28"
  sha256 "7209320fa2ccfc861648ee0942935075772bcab185b69169dd522e30815ca8cb"

  url "https://dynacom.studio/download/appswitcher/releases/951255531/AppSwitcher-#{version}.dmg",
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
