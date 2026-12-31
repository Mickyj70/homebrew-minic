class Minic < Formula
  desc "Run Compose projects with rootless Podman"
  homepage "https://github.com/Mickyj70/minic"
  url "https://github.com/Mickyj70/minic/releases/download/v0.4.0/minic-v0.4.0-darwin-arm64.tar.gz"
  version "0.4.0"
  sha256 "964f544f2d7a0455d1207217b998d31a3a046b3a96035d78f8fe2c126d1a3a91"
  license "Apache-2.0"

  depends_on :macos
  depends_on arch: :arm64
  depends_on "podman"

  def install
    bin.install "minic"
    pkgshare.install "examples"
  end

  test do
    assert_equal "minic v0.4.0", shell_output("#{bin}/minic --version").strip
  end
end
