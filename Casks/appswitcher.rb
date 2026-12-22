cask "appswitcher" do
  version "0.2.27"
  sha256 "2a1d201c663c7c5bf2d9d49a9877143790684da49eca1617b5709c71eca4d4cc"

  url "https://dynacom.studio/download/appswitcher/releases/857346343/AppSwitcher-#{version}.dmg",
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
