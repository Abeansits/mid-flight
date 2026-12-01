class Midflight < Formula
  desc "On-demand consult with Codex, Gemini, Antigravity, OpenCode, Oz, Grok, or Claude"
  homepage "https://github.com/Abeansits/mid-flight"
  url "https://github.com/Abeansits/mid-flight/archive/refs/tags/v1.20.0.tar.gz"
  sha256 "7f8428f362eb5e7cd553a4450535d0dba2612c19695f9460b610fa2b3398fa30"
  license "MIT"
  head "https://github.com/Abeansits/mid-flight.git", branch: "main"

  depends_on "bash"

  def install
    libexec.install "bin", "scripts", "commands", "prompts", "hosts", "docs",
                    ".claude-plugin", "LICENSE", "README.md", "ROADMAP.md"
    chmod 0755, libexec/"bin/midflight"
    bin.install_symlink libexec/"bin/midflight"
  end

  test do
    assert_match(/\Amidflight \d+\.\d+\.\d+\n/, shell_output("#{bin}/midflight --version"))
    assert_path_exists libexec/"scripts/query.sh"
    assert_path_exists libexec/".claude-plugin/plugin.json"
  end
end
