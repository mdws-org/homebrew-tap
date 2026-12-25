class SquintCli < Formula
  desc "Image optimizer that targets perceived quality: the command-line tool"
  homepage "https://github.com/mdws-org/squint"
  version "1.0.0"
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
      url "https://github.com/mdws-org/squint/releases/download/v1.0.0/squint-cli-1.0.0-linux-x86_64.tar.gz"
      sha256 "f6e037ce211bc3e2d111bb776eabf20f4af831a9109ca1833fdd5d9790aef721"
    end
    on_arm do
      url "https://github.com/mdws-org/squint/releases/download/v1.0.0/squint-cli-1.0.0-linux-arm64.tar.gz"
      sha256 "d2bf1aeb50a4ff7729162b8322ff15cd51150cc5933b843a9cdaf176e2eebe9d"
    end
  end

  def install
    bin.install "squint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/squint --version")
  end
end
