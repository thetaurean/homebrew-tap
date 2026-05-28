class ZellijGabi < Formula
  desc "Zellij terminal multiplexer with gabi-specific pane primitive patches"
  homepage "https://github.com/thetaurean/zellij"
  license "MIT"
  head "https://github.com/thetaurean/zellij.git", branch: "gabi-pane-primitives"

  # Stable release will be added once v0.44.3-gabi.1 is tagged on the fork:
  #   url     "https://github.com/thetaurean/zellij/archive/refs/tags/v0.44.3-gabi.1.tar.gz"
  #   sha256  "<sha256 of the tarball>"
  #   version "0.44.3-gabi.1"

  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release", "--locked"
    bin.install "target/release/zellij" => "zellij-gabi"
  end

  test do
    assert_match(/zellij/i, shell_output("#{bin}/zellij-gabi --version"))
  end
end
