class Rite < Formula
  desc "DSL and runtime for cryptographic key ceremonies"
  homepage "https://ritely.io"
  url "https://github.com/rite-ly/rite/releases/download/v0.10.0/rite-0.10.0-darwin-arm64.tar.gz"
  sha256 "83347d7e6b8129bd551a0d288a4e65907d0cb2e5a5dee17c4fa06e02444fa1c1"
  license "GPL-3.0-only"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/rite-ly/rite/releases/download/v0.10.0/rite-0.10.0-linux-amd64.tar.gz"
      sha256 "a5c663f973e94101ec9650fbbeb00fa8c4991facd6093e432693cce75af9c6b9"
    end
    on_arm do
      url "https://github.com/rite-ly/rite/releases/download/v0.10.0/rite-0.10.0-linux-arm64.tar.gz"
      sha256 "769d3446bc26b6f3b58e208f99f468e031821dc065247950f74b1e66bf546b66"
    end
  end

  def install
    bin.install "rite"
    generate_completions_from_executable(bin/"rite", "completions")
  end

  test do
    assert_match "cryptographic key ceremonies", shell_output("#{bin}/rite --help")
  end
end
