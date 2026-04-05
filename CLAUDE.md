# interdeploy

Deploy monitoring and auto-fix plugin for Claude Code.

## What It Does

- **PostToolUse hook** detects `git push` in Vercel-integrated repos and reminds to run `/deploy-watch`
- **`/deploy-watch` skill** polls the Vercel deployment via GitHub API, diagnoses failures, fixes code, and re-pushes (up to 3 attempts)

## Architecture

- Uses `gh api` for deployment status (no Vercel token required)
- Falls back through: local `pnpm build` → `npx vercel inspect --logs` → GitHub check runs
- Hook only fires in repos with `vercel.json` or `.vercel/` directory

## Dependencies

- `gh` CLI (authenticated)
- Git
- Optional: Vercel CLI for richer build logs
