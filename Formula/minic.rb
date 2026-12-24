class Minic < Formula
  desc "Run Compose projects with rootless Podman"
  homepage "https://github.com/Mickyj70/minic"
  url "https://github.com/Mickyj70/minic/releases/download/v0.3.0/minic-v0.3.0-darwin-arm64.tar.gz"
  version "0.3.0"
  sha256 "3aef288ec8c3b9674306dd4851125afb2f36dd640057f5f3cd8dfb3809b7c14c"
  license "Apache-2.0"

  depends_on :macos
  depends_on arch: :arm64
  depends_on "podman"

  def install
    bin.install "minic"
    pkgshare.install "examples"
  end

  test do
    assert_equal "minic v0.3.0", shell_output("#{bin}/minic --version").strip
  end
end
