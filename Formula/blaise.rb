class Blaise < Formula
  desc "Blaise AI agent CLI: run Blaise sessions on your own machines"
  homepage "https://askblaise.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BlaiseAgent/cli/releases/download/v2026.11.1/blaise-2026.11.1-darwin-arm64.tar.gz"
      sha256 "578775d1f58a0fc4b25596201fdc70c2c770ce96718174251142726e5c3f308e"
    end
    on_intel do
      url "https://github.com/BlaiseAgent/cli/releases/download/v2026.11.1/blaise-2026.11.1-darwin-x64.tar.gz"
      sha256 "13b008905c2792c38db573a5bfb4f04781b9ac9649ff6420d46af1ad01d8280f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BlaiseAgent/cli/releases/download/v2026.11.1/blaise-2026.11.1-linux-arm64.tar.gz"
      sha256 "d5ff3e74ac5aebcafe052aea40c3a607b996229713f3daaa4d3bc7cb0d84a0da"
    end
    on_intel do
      url "https://github.com/BlaiseAgent/cli/releases/download/v2026.11.1/blaise-2026.11.1-linux-x64.tar.gz"
      sha256 "a209efdcd057f3be9513a3c2fe117bf7a3e093b081184a5452705db917891e6f"
    end
  end

  # The binary carries its own runtime after the executable image; stripping would corrupt it.
  skip_clean "bin/blaise"

  def install
    bin.install "blaise"
  end

  def caveats
    <<~EOS
      Blaise runs agents with Claude Code, which has to be installed and signed in separately.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blaise --version")
  end
end
