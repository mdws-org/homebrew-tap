class SquintCli < Formula
  desc "Image optimizer that targets perceived quality: the command-line tool"
  homepage "https://github.com/mdws-org/squint"
  version "1.1.0"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # On a Mac the cask installs the application, which is the supported build
  # there; this formula has no macOS archive to install.
  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/mdws-org/squint/releases/download/v1.1.0/squint-cli-1.1.0-linux-x86_64.tar.gz"
      sha256 "edc24ef840dc3ae054a701d07806a2b2eb3c2edc0a197767c2d97e860a772ae2"
    end
    on_arm do
      url "https://github.com/mdws-org/squint/releases/download/v1.1.0/squint-cli-1.1.0-linux-arm64.tar.gz"
      sha256 "094462f5585e5d513704361295f66e4b9ca5e1d42d265b124051c40031641eba"
    end
  end

  def install
    bin.install "squint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/squint --version")
  end
end
