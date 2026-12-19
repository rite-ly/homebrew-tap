class Rite < Formula
  desc "DSL and runtime for cryptographic key ceremonies"
  homepage "https://ritely.io"
  url "https://github.com/rite-ly/rite/releases/download/v0.11.0/rite-0.11.0-darwin-arm64.tar.gz"
  sha256 "d311a7ef414e24aa4a030f657ec6782e4e8536e901a2273c756eaf7858fb0c27"
  license "GPL-3.0-only"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/rite-ly/rite/releases/download/v0.11.0/rite-0.11.0-linux-amd64.tar.gz"
      sha256 "0898a2d691ff74489baf48943fb9c7b31aaa4915bc7223f3e29b4628f799f03c"
    end
    on_arm do
      url "https://github.com/rite-ly/rite/releases/download/v0.11.0/rite-0.11.0-linux-arm64.tar.gz"
      sha256 "cfa63d01db8fd913f793dadf3a856d8d35e44962e598ee84a967f189921d49f1"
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
