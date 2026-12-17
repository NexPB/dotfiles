# Dotfiles

My personal dotfiles.

## New Mac setup

1. Install the Xcode Command Line Tools, which provide `git`:

   ```sh
   xcode-select --install
   ```

2. Sign in to the App Store, so `brew bundle` can install the `mas` apps.

3. Clone this repo over HTTPS (no SSH key yet) and run the bootstrap script:

   ```sh
   mkdir -p ~/personal
   git clone https://github.com/NexPB/dotfiles.git ~/personal/dotfiles
   cd ~/personal/dotfiles
   ./bootstrap.sh
   ```

   It installs Homebrew, everything in `Brewfile`, oh-my-zsh with its theme and plugins, links the
   dotfiles with dotbot, and asks whether to run `macos.sh`. Pass `--macos` or `--no-macos` to skip
   the question. A file that already exists where dotbot puts a link moves to `<file>.pre-dotfiles`.
   Run it again at any time; it skips what is already done.

4. Create `~/.secrets` and `~/.zshrc.local` (see below), then open a new terminal.

5. Work through the manual checklist below.

To refresh the package list from a Mac you use, run `brew bundle dump --file=./Brewfile --force` and
prune the dependencies it adds (`brew leaves` lists the formulae you installed yourself).

## Files kept out of this repo

`zsh/zshrc` sources these if they exist. Copy them from the old Mac, or write them by hand.

- `~/.secrets`: `export NAME=value` lines for tokens (`chmod 600`). Never commit it.
- `~/.zshrc.local`: aliases with server addresses and work URLs.
- `~/.ssh/config.local`: private SSH hosts. `./install` seeds an empty one.

## Manual checklist

- [ ] SSH keys: copy the keys you still need from the old `~/.ssh` (AirDrop or 1Password, not a
      repo), then `chmod 600 ~/.ssh/<key>`. Or generate a new key with
      `ssh-keygen -t ed25519` and add it to GitHub and to each server. Never copy `known_hosts`.
- [ ] Switch this repo's remote to SSH once a key works:
      `git remote set-url origin git@github.com:NexPB/dotfiles.git`.
- [ ] `~/.npmrc` and `~/.netrc` hold auth tokens: copy them, or log in again (`npm login`,
      `heroku login`).
- [ ] Sign in: 1Password, `gh auth login`, Claude, Slack, Spark, Notion, Figma, Discord, Docker,
      Postman, Cloudflare WARP, `cloudflared tunnel login`, `ngrok config add-authtoken`.
- [ ] Browsers: sign in to Chrome and Firefox sync. Profiles are not copied.
- [ ] Licences: Shottr, superwhisper, and any other paid app.
- [ ] App data worth copying from `~/Library/Application Support`: Raycast (use its
      Export Settings & Data), Beekeeper Studio (saved connections), Stretchly, superwhisper
      (settings; models download again).
- [ ] Install the tools that are not in Homebrew: Claude Code, git-ai, Composio CLI, Maestro, Rex.
- [ ] Copy `~/.claude` project memory and history if you want them; settings and skills come from
      this repo.
- [ ] GPG: the old Mac has no private GPG keys, so there is nothing to move.
- [ ] Log out and back in after `macos.sh` so keyboard and trackpad settings apply.

## Dotbot

This repository uses [Dotbot](https://github.com/anishathalye/dotbot) to bootstrap my dotfiles.
Its pulled as a submodule to the `dotbot` directory.

## Tools

- [Ghostty](https://github.com/ghostty/ghostty) - A modern, minimal, and customizable terminal emulator.

## comment-guard (experimental)

A Claude Code `PostToolUse` hook that flags comments an edit added which break the comment rules in
`agents/AGENTS.md`. It reports; it never blocks an edit.

The binary is committed at `agents/bin/comment-guard-<sha>`, where `<sha>` is the `harness` commit it
was built from. It is `darwin/arm64`. The symlink `~/.claude/bin/comment-guard` keeps a stable name,
so the hook command in `agents/claude-settings.json` does not change when you build a new one.

To build a new one, replace the old file and point the link at the new name:

```sh
cd ~/personal/harness && make build
SHA=$(git rev-parse --short HEAD)
cd ~/personal/dotfiles
git rm agents/bin/comment-guard-*
cp ~/personal/harness/bin/comment-guard agents/bin/comment-guard-$SHA
# set the ~/.claude/bin/comment-guard link in install.conf.yaml to the new name, then:
./install
```

The name carries the source commit, so `ls agents/bin/` against `git -C ~/personal/harness log` says
whether the committed binary is stale. Each build adds about 2.8 MB to `.git` permanently; git stores
a new copy and cannot delta-compress it.

To turn the hook off, set `COMMENT_GUARD=off`. See [FLAGS.md](FLAGS.md).

## Dev tools (managed by [mise](https://mise.jdx.dev))

Declared in `mise/config.toml`, symlinked to `~/.config/mise/config.toml`. Run `./install` (which calls `mise install`) to sync.

- [ripgrep](https://github.com/BurntSushi/ripgrep) - Fast recursive grep.
- [fd](https://github.com/sharkdp/fd) - User-friendly alternative to `find`.
