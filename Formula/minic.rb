class Minic < Formula
  desc "Run Compose projects with rootless Podman"
  homepage "https://github.com/Mickyj70/minic"
  url "https://github.com/Mickyj70/minic/releases/download/v0.1.0/minic-v0.1.0-darwin-arm64.tar.gz"
  version "0.1.0"
  sha256 "f2da50ccd405c836d90e3d4105b54143392dfaa43ececf9ed945982997209c55"
  license "Apache-2.0"

  depends_on :macos
  depends_on arch: :arm64
  depends_on "podman"

  def install
    bin.install "minic"
    pkgshare.install "examples"
  end

  test do
    assert_equal "minic v0.1.0", shell_output("#{bin}/minic --version").strip
  end
end
