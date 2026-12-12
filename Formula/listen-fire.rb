class ListenFire < Formula
  desc "Listen-Fire: the movement language and its local runner"
  homepage "https://github.com/listen-fire/listen-fire"
  version "0.17.2"
  license "Apache-2.0"

  # The built-in modules are TypeScript and need Node once a system is connected.
  depends_on "node"

  on_macos do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.17.2/lf-v0.17.2-aarch64-apple-darwin.tar.gz"
      sha256 "64c5a284dfa8fa8fc759c794d60b5ce7bb7f657b665f07e267db336917cecbd0"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.17.2/lf-v0.17.2-x86_64-apple-darwin.tar.gz"
      sha256 "bc96a09514b79875b00ff1a4486279be1516fba41f41048dfb0cc1a306439221"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.17.2/lf-v0.17.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4f2f040c244d2198dbf6e6e6e3df8470ab738a8f07fe4c13aead4cd5b24ae25e"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.17.2/lf-v0.17.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2e750c2839c33096e5d69ebbe2d47473cda0ffc6fbe78623263361e9f7fb35de"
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
