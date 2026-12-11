class ListenFire < Formula
  desc "Listen-Fire: the movement language and its local runner"
  homepage "https://github.com/listen-fire/listen-fire"
  version "0.17.0"
  license "Apache-2.0"

  # The built-in modules are TypeScript and need Node once a system is connected.
  depends_on "node"

  on_macos do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.17.0/lf-v0.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "22b77a24cee90ff4000e9c10e189775e25413b68a31c03c233be8e53448b5779"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.17.0/lf-v0.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "6aefd7ace77f4cecfa27bab8bba612c1198d4b3ff1022833acfcac85b66011d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.17.0/lf-v0.17.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "631afb5dd6a873a5a2df62903a00dffc57eccda0915884be3a723af7920f9b36"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.17.0/lf-v0.17.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "51f8cfeb9ca96f6fab152511d56480da186ea6265f60a1d367ef5ac65ad357b6"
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
