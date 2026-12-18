# Applications not in Homebrew

- Google Chrome: download it from google.com/chrome.
- Rex: no install command. Download `Rex.app` from Superlogical, or copy it from the old Mac.
- Claude Code: `curl -fsSL https://claude.ai/install.sh | bash`
- git-ai: `curl -sSL https://usegitai.com/install.sh | bash`
  The installer edits `zsh/zshrc` and `agents/claude-settings.json` through their links, but both
  already hold what it adds. Discard its edits: `git checkout -- zsh/zshrc agents/claude-settings.json`.
  Keep the `[trace2]` block in `git/config`: git-ai reads git events from that socket.
- Maestro: `curl -fsSL https://get.maestro.mobile.dev | bash`
- Spark: install from the Mac App Store when needed.
