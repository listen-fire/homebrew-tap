class ListenFire < Formula
  desc "Listen-Fire: the movement language and its local runner"
  homepage "https://github.com/listen-fire/listen-fire"
  version "0.18.2"
  license "Apache-2.0"

  # The web plugins are TypeScript and need Node.
  depends_on "node"

  on_macos do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.18.2/lf-v0.18.2-aarch64-apple-darwin.tar.gz"
      sha256 "20d91238a1a5a346fcafa72d903d1674e9cfa199380b4ec9d4a1bbd9f317eb75"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.18.2/lf-v0.18.2-x86_64-apple-darwin.tar.gz"
      sha256 "c6e653fcc0e25c08d85d60246082015ebc3b8249de680b1db9944402f92b0061"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.18.2/lf-v0.18.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b82f1afa0dfc2934633cc9af63af9411f6699165454de987b38b0baf0845bdb1"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.18.2/lf-v0.18.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "27465080f0ff21b0ed49fce3cad0586a51bb8f185dd20edbedda13cfb2076f18"
    end
  end

  def install
    # bin/ and share/ stay together: listen-fire finds its modules at <prefix>/share/lf/modules.
    prefix.install Dir["*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/listen-fire --version")
  end
end
