class Prayers < Formula
  desc "Orthodox prayer book of orthodoxprayers.net, typeset in the terminal"
  homepage "https://github.com/mdws-org/prayers"
  url "https://github.com/mdws-org/prayers/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "6e15290b653554445ea086ec547f4beda278b913a5b9894767e9b874a8298980"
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
