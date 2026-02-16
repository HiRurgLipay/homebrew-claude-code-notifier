class ClaudeCodeNotifier < Formula
  desc "Native macOS notifications for Claude Code with Claude icon"
  homepage "https://github.com/HiRurgLipay/Claude-Code-notifier"
  url "https://github.com/HiRurgLipay/Claude-Code-notifier/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "e86e284d28e3efdce5e6dbe32c1d77a426d88a2d71cf2930e051608f4802fd1a"
  license "MIT"

  depends_on "terminal-notifier"
  depends_on :macos

  def install
    bin.install "install.sh" => "claude-code-notifier-install"
    bin.install "setup-hooks.sh" => "claude-code-notifier-hooks"
  end

  def caveats
    <<~EOS
      To complete installation, run:
        claude-code-notifier-install

      Then enable notifications in:
        System Settings → Notifications → Claude Notify

      To setup Claude Code hooks:
        claude-code-notifier-hooks
    EOS
  end

  test do
    system "#{bin}/claude-code-notifier-install", "--help"
  end
end
