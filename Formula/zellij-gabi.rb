class ZellijGabi < Formula
  desc "Zellij terminal multiplexer with gabi-specific pane primitive patches"
  homepage "https://github.com/thetaurean/zellij"
  url "https://github.com/thetaurean/zellij/archive/refs/tags/v0.44.3-gabi.1.tar.gz"
  version "0.44.3-gabi.1"
  sha256 "624c106d184b72c9b4cf4838751c393ae89f3e0a984157394d5b069b88e8b427"
  license "MIT"
  head "https://github.com/thetaurean/zellij.git", branch: "gabi-pane-primitives"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
    mv bin/"zellij", bin/"zellij-gabi"
  end

  test do
    assert_match(/zellij/i, shell_output("#{bin}/zellij-gabi --version"))
  end
end
