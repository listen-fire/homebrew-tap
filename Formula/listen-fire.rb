class ListenFire < Formula
  desc "Listen-Fire: the movement language and its local runner"
  homepage "https://github.com/listen-fire/listen-fire"
  version "0.16.4"
  license "Apache-2.0"

  # The built-in modules are TypeScript and need Node once a system is connected.
  depends_on "node"

  on_macos do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.16.4/lf-v0.16.4-aarch64-apple-darwin.tar.gz"
      sha256 "2ad24ad36ea243c73194e2bbc6ccb12d347cb3bfdad7cfb29de0139272ff7b61"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.16.4/lf-v0.16.4-x86_64-apple-darwin.tar.gz"
      sha256 "a62d8b58f2453b909d142c3d0df0c952ef61f18fbd58fa578006cc742af70842"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.16.4/lf-v0.16.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a4e5597ecf859f59ed1edf0d3c8d8f7042dfad703d88d8a63f602d08fe9bceed"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.16.4/lf-v0.16.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4518da2a3c52764eb8eb54dedf0e8e0efaa46d465c77db2d13aa226a288c84f6"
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
