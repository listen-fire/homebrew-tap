class ListenFire < Formula
  desc "Listen-Fire: the movement language and its local runner"
  homepage "https://github.com/listen-fire/listen-fire"
  version "0.16.2"
  license "Apache-2.0"

  # The built-in modules are TypeScript and need Node once a system is connected.
  depends_on "node"

  on_macos do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.16.2/lf-v0.16.2-aarch64-apple-darwin.tar.gz"
      sha256 "bce1bcf99627a8060f1396d96b3a23adadeaf25f3253e7acdf9b24fd60517ee5"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.16.2/lf-v0.16.2-x86_64-apple-darwin.tar.gz"
      sha256 "abd7a20eb90295f92014f394078de180ea678c12bd177e9948b8e1f1b6c77900"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.16.2/lf-v0.16.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2a7d8542919b30100ab75424d3326c30b2e588a786cc38ff32b1db77600a1bf5"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.16.2/lf-v0.16.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e8f3dd6d38d8454f03c671c213e998b86a14f8449621c255d6b3919834760c45"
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
