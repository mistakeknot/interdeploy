# interdeploy

Deploy monitoring and auto-fix plugin for [Claude Code](https://claude.com/claude-code).

Watches Vercel deployments after `git push`. If the deploy fails, automatically diagnoses the build error, fixes the code, pushes the fix, and re-monitors — up to 3 fix cycles.

## Installation

```bash
claude plugins add /path/to/interdeploy
```

Or via the Interagency Marketplace:
```bash
claude plugins add interdeploy
```

## Usage

After any `git push` in a Vercel-integrated repo, the plugin hook will remind you:

```
Pushed abc1234 on main. Vercel deploy starting.
Run /deploy-watch to monitor and auto-fix any build failures.
```

Run `/deploy-watch` to start the monitor-fix loop.

## How It Works

1. **Detect** — Finds the deployment for HEAD via GitHub Deployments API
2. **Poll** — Checks status every 15s (up to 10 min)
3. **Diagnose** — On failure, gets build logs (local build → Vercel CLI → GitHub check runs)
4. **Fix** — Makes minimal code change, verifies with local build
5. **Push** — Commits fix and pushes, triggering new deploy
6. **Repeat** — Goes back to step 1 (max 3 cycles)

## Requirements

- `gh` CLI authenticated with repo access
- Git repo with Vercel integration
- Optional: Vercel CLI (`npm i -g vercel`) for richer build logs

## License

MIT
