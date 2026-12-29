class Inix < Formula
  desc "Build, sign, notarise, and deploy Apple apps from Linux and macOS"
  homepage "https://inix.run"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DynacomSolutions/iNIX/releases/download/v0.6.0/inix-darwin-arm64.tar.gz"
      sha256 "99b258491982420b1604cb4e6a0d1220b6c97e44831cc25ae2ac4ee0e01f41f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DynacomSolutions/iNIX/releases/download/v0.6.0/inix-linux-arm64.tar.gz"
      sha256 "cf1c1d0cb1a2197c96d25f9d166d0459780780ee1c7886cbb0e961c69f80862a"
    end

    on_intel do
      url "https://github.com/DynacomSolutions/iNIX/releases/download/v0.6.0/inix-linux-amd64.tar.gz"
      sha256 "b2e877c035fec5c5c796e13f2e2f3c8c1ab560183ac44637696a11a67a73196f"
    end
  end

  def install
    bin.install "inix"
    doc.install "LICENSE", "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inix version")
    assert_match "device", shell_output("#{bin}/inix --help")
  end
end
