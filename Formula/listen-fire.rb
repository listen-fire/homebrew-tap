class ListenFire < Formula
  desc "Listen-Fire: the movement language and its local runner"
  homepage "https://github.com/listen-fire/listen-fire"
  version "0.16.3"
  license "Apache-2.0"

  # The built-in modules are TypeScript and need Node once a system is connected.
  depends_on "node"

  on_macos do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.16.3/lf-v0.16.3-aarch64-apple-darwin.tar.gz"
      sha256 "64c0bb458696b5f6e77c24cee77af3923df05a6ce37cc07243839dc236af0fda"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.16.3/lf-v0.16.3-x86_64-apple-darwin.tar.gz"
      sha256 "9938f88d2eae1893aea9c0130e93e107681bb826697dcc691d794c897a6f8377"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.16.3/lf-v0.16.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4bc47a0a5359f8af013d1db2c3a1313c74e83a7c5bd3d8ae802fe2fa28797d56"
    end
    on_intel do
      url "https://github.com/listen-fire/listen-fire/releases/download/lf-v0.16.3/lf-v0.16.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f95afebef9e20ded71e20ca5cb9aa99643426f2175c6bf5d4122767208dd0e9d"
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
