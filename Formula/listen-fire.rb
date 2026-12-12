class ListenFire < Formula
  desc "Listen-Fire: the movement language and its local runner"
  homepage "https://github.com/listen-fire/listen-fire"
  version "0.17.1"
  license "Apache-2.0"

  # The built-in modules are TypeScript and need Node once a system is connected.
  depends_on "node"

  on_macos do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.17.1/lf-v0.17.1-aarch64-apple-darwin.tar.gz"
      sha256 "aa3a31c08263da43f29c615f1de756d4d7383f3102c2c67413688637d594442b"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.17.1/lf-v0.17.1-x86_64-apple-darwin.tar.gz"
      sha256 "7fcb0e99c4384f7a5e4dc3590db1b9a0235bc825071653801fd6cd34b192ca9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.17.1/lf-v0.17.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4f63f340674cddf9f37df5977ccb13fb970175ac1c1c31a689d941b88e6fcae2"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.17.1/lf-v0.17.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5dbc3d85d64b9c4b078f9a7322cafd6063ae7f74eb97d4fe4efceb22f6ac264c"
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
