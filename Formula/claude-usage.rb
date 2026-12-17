class ClaudeUsage < Formula
  desc "See how full each 5-hour Claude cycle got, day by day"
  homepage "https://github.com/bsns-casual/claude-usage"
  url "https://github.com/bsns-casual/claude-usage/releases/download/v1.0.0/claude-usage-1.0.0.tar.gz"
  sha256 "378d8f444d696c89f54b2a6fd99689b361c22f623547c5211178549f6db43254"
  license "GPL-3.0-or-later"

  # Runs in the background as a LaunchAgent and reads Claude Code's own logs.
  depends_on :macos
  depends_on "node"

  def install
    libexec.install "bin", "src", "web", "package.json"
    # The opt path stays the same across versions. The program notices when it
    # points somewhere new and restarts itself.
    (bin/"claude-usage").write_env_script opt_libexec/"bin/usage.js", PATH: "#{formula_opt_bin("node")}:$PATH"
  end

  def caveats
    <<~EOS
      To start recording:
        claude auth login
        claude-usage start

      Before removing it with Homebrew, to stop it and delete what it saved:
        claude-usage uninstall
    EOS
  end

  test do
    assert_match "claude-usage #{version}", shell_output("#{bin}/claude-usage --version")
  end
end
