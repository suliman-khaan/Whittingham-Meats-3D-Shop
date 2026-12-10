# Whittingham Meats 3D Shop

The engineering plan is in PLAN.md. Read it before starting work.

## Branches
- `development` is the integration branch. All work branches from it and merges back by PR.
- `main` is the release branch. Never commit to it directly. It changes only through `scripts/release.sh <version>` after a phase passes both review gates.
- Development-only files (this file, PLAN.md, .claude/, .githooks/, anything in .release-exclude) must never reach main.

## Commit and PR rules
- Never add AI attribution anywhere: no Co-Authored-By lines for AI tools, no "Generated with ..." footers, no mention of any AI assistant in commit messages, PR titles/bodies, code comments, changelogs or docs.
- Conventional Commits with the page or area as scope, e.g. `feat(hero): ...`, `fix(basket): ...`.
- One page or feature per branch (`page/<name>`, `feat/...`, `fix/...`) and per PR; squash merge into development.
- Plain ASCII in commit messages: no em-dashes, no section symbols, no emoji.

## Code comments
- Default to none. Comment only why, in one or two plain lines.
- Never reference the plan or its sections, never use the section symbol, no step lists, banners, emoji or tutorial tone.
- TODOs need an issue number: `// TODO(#42): ...`.

## Design rules
- The site must not look AI-made. Follow PLAN.md section 7: no gradients/glow/glassmorphism, no Inter by default, no emoji labels, no AI-generated imagery, no template marketing copy. Design tokens only.

## Phase review
- At the end of each phase, review the full diff since the previous tag against the code gate checklist in PLAN.md section 14.1 (leaks, security, performance, memory, code quality, comments, tests) and fix findings before the phase closes.
