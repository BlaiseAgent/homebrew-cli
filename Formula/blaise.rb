class Blaise < Formula
  desc "Blaise AI agent CLI: run Blaise sessions on your own machines"
  homepage "https://askblaise.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/BlaiseAgent/cli/releases/download/v2026.12.1/blaise-2026.12.1-darwin-arm64.tar.gz"
      sha256 "ff2ffd313605084139186123fde12024fe25cf55c9fb993c40956c9a03d581b1"
    end
    on_intel do
      url "https://github.com/BlaiseAgent/cli/releases/download/v2026.12.1/blaise-2026.12.1-darwin-x64.tar.gz"
      sha256 "389d7fc5bcde242787626fca62b32bd801faea1da62dbc224bf9966516edb4e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BlaiseAgent/cli/releases/download/v2026.12.1/blaise-2026.12.1-linux-arm64.tar.gz"
      sha256 "e974886374b86d38a51eb1ab42a2fe2bfae2f966123f604e99a5c7834e042456"
    end
    on_intel do
      url "https://github.com/BlaiseAgent/cli/releases/download/v2026.12.1/blaise-2026.12.1-linux-x64.tar.gz"
      sha256 "74d6d355eada5aa766523f3279aa4b9c9490561a0d076d517eb8f333def3827c"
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
