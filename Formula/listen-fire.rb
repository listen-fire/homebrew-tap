class ListenFire < Formula
  desc "Listen-Fire: the movement language and its local runner"
  homepage "https://github.com/listen-fire/listen-fire"
  version "0.18.0"
  license "Apache-2.0"

  # The web plugins are TypeScript and need Node.
  depends_on "node"

  on_macos do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.18.0/lf-v0.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "3a9d9464b0a09318f06229fed2b3e1a549459ccc94afea806933355802624935"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.18.0/lf-v0.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "deeac23ee65ab6a258e51824f7bb7cdd4dc1559d696ebbed0c6d2611343d0f2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.18.0/lf-v0.18.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5ea8a1bd481e56b51e9b711de4bedf87280080e138215ffdd7ca23413bfaf131"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.18.0/lf-v0.18.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8dd90bb7af8577c45cb54404b3e74c83c35788049de384ed835f9187a8b255fc"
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
