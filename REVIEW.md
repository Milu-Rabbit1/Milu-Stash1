# Review rules for Milu-Stash1

/code-review reads this file on every review in this repository. Flag any diff that breaks a rule below.

## Commits and pull requests
- Model identifiers (such as `claude-haiku-5-5` or a model's display name) must not appear in commit messages, PR titles or PR bodies.
- No force pushes to a shared branch.
- Do not add a PR comment, issue or release from automation unless the repo owner asked for it.

## Settings and config
- `.claude/settings.json` belongs to the Ravenseat setup. Never overwrite it with another settings file.
- `queue.config.json` and every `*.json` file must still parse as JSON. CI checks this.
- Do not commit local-only settings (for example `.claude/settings.local.json`).

## CLAUDE.md
- The last line of `CLAUDE.md` must stay `@CLAUDE.queue.md`. The shared project copy does not have that line.
- Apart from that line, the repo `CLAUDE.md` should match the shared project copy.

## Secrets and private data
- This repository is public. Flag any token, key, password, email address, or personal or private data in a diff.
- Game logs, raid records and other private project data must not be committed.

## Automation
- Nothing may push to the base branch automatically. Pushes happen only when the repo owner asks for them.
- Scripts that run in CI must not print secrets.

## Gates
- The `gates` check and the Ravenseat gates workflow must pass before a PR merges.
