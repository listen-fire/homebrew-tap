class ListenFire < Formula
  desc "Listen-Fire: the movement language and its local runner"
  homepage "https://github.com/listen-fire/listen-fire"
  version "0.16.5"
  license "Apache-2.0"

  # The built-in modules are TypeScript and need Node once a system is connected.
  depends_on "node"

  on_macos do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.16.5/lf-v0.16.5-aarch64-apple-darwin.tar.gz"
      sha256 "fcae67a79b25695dc227186b2d0f3ae57f5c7954983ca7a18582f1182d68b453"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.16.5/lf-v0.16.5-x86_64-apple-darwin.tar.gz"
      sha256 "7d4dacce459eb8903fb644df7ff157627cf66a3d4a47c2ef2a3e8c21bc23e00c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.16.5/lf-v0.16.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5f24a4f2af1e02991acd649b09e45695a2163c9ac00e934e146951f32f4c7d10"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.16.5/lf-v0.16.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5b39ec0df71e34296eea8d48502334522e40339b18ba7ac22b24e0a2f82a9ea1"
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
