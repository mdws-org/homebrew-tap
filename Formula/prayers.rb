class Prayers < Formula
  desc "Orthodox prayer book of orthodoxprayers.net, typeset in the terminal"
  homepage "https://github.com/mdws-org/prayers"
  url "https://github.com/mdws-org/prayers/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "6c2ab3be2d1216bc82e3e80618cae58a894cce56ac905db72f47d3b66fe8f01b"
  license all_of: ["MIT", "OFL-1.1"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "Morning Rule", shell_output("#{bin}/prayers list")
    assert_match "KATHISMA", shell_output("#{bin}/prayers kathisma 1 --text").upcase
  end
end
