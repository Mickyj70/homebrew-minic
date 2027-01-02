class Minic < Formula
  desc "Run Compose projects with rootless Podman"
  homepage "https://github.com/Mickyj70/minic"
  url "https://github.com/Mickyj70/minic/releases/download/v0.5.0/minic-v0.5.0-darwin-arm64.tar.gz"
  version "0.5.0"
  sha256 "cd3419a6de4ea6e94509beaa6617151b027f3ec858e2141547c2b1d3cd18b83f"
  license "Apache-2.0"

  depends_on :macos
  depends_on arch: :arm64
  depends_on "podman"

  def install
    bin.install "minic"
    pkgshare.install "examples"
  end

  test do
    assert_equal "minic v0.5.0", shell_output("#{bin}/minic --version").strip
  end
end
