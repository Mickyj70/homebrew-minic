class Minic < Formula
  desc "Run Compose projects with rootless Podman"
  homepage "https://github.com/Mickyj70/minic"
  url "https://github.com/Mickyj70/minic/releases/download/v0.2.0/minic-v0.2.0-darwin-arm64.tar.gz"
  version "0.2.0"
  sha256 "16c95cdf5a3ca1aaa2a926f06db0d02ba0cad1490de5f7d2ad9e5b1cebc8a52c"
  license "Apache-2.0"

  depends_on :macos
  depends_on arch: :arm64
  depends_on "podman"

  def install
    bin.install "minic"
    pkgshare.install "examples"
  end

  test do
    assert_equal "minic v0.2.0", shell_output("#{bin}/minic --version").strip
  end
end
