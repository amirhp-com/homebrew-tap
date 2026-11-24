cask "claude-code-statusline" do
  version "1.0.0"
  sha256 "ea171c4e86df010724bd0231b4c9fe3fd5ccb955ec46fcab265d8307ac70c4bf"

  url "https://github.com/amirhp-com/claude-code-statusline/archive/refs/tags/v#{version}.tar.gz"
  name "Claude Code status line"
  desc "Two-line status line for Claude Code with usage limits and reset timers"
  homepage "https://github.com/amirhp-com/claude-code-statusline"

  depends_on formula: "jq"
  depends_on :macos

  binary "claude-code-statusline-#{version}/statusline.sh", target: "claude-code-statusline"

  caveats <<~EOS
    Turn it on in Claude Code:
      claude-code-statusline install
    Turn it off before uninstalling:
      claude-code-statusline uninstall
  EOS
end
