class ListenFire < Formula
  desc "Listen-Fire: the movement language and its local runner"
  homepage "https://github.com/listen-fire/listen-fire"
  version "0.18.1"
  license "Apache-2.0"

  # The web plugins are TypeScript and need Node.
  depends_on "node"

  on_macos do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.18.1/lf-v0.18.1-aarch64-apple-darwin.tar.gz"
      sha256 "53fb60c65c8d2dffbab9c231910ddb4e232231480a0fd9ef8682f5811a783a71"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.18.1/lf-v0.18.1-x86_64-apple-darwin.tar.gz"
      sha256 "4b2090ca019dca2d3f8cc272d1f0ae2c23c1292498efe61f47e4f0f1e395e507"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.18.1/lf-v0.18.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6543fff3f36ecaf422315c754ef3d50b46e8068e4beb867f82853044c98a2919"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.18.1/lf-v0.18.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1a865abfa7517ebb37ad7a2b2633a79dd6fe4ab74b47d4d1fd52d7b487cf44d8"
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
