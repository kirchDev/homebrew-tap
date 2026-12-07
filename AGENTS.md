# homebrew-tap

The shared Homebrew tap `kirchdev/tap`. Formulae live in `Formula/` and install release binaries built elsewhere.

## Rules

- **`main` is the only branch.** There is no release pipeline, changelog or Node tooling here.
- **Never hand-edit a `url` or `sha256` for a new version.** The release workflow of the packaged project writes them after it has verified its signed archives. That is the `homebrew` job in the `release.yml` of [forgemap](https://github.com/kirchDev/forgemap/blob/main/.github/workflows/release.yml) and of [gitignore-sync](https://github.com/kirchDev/gitignore-sync/blob/main/.github/workflows/release.yml).
- **Keep each `sha256` on the line below its `url`, and the version literal in the `url`.** The release job rewrites those lines and stops if it does not find each archive once. `forgemap self-update` reads the latest version from the first `url`.
- A formula has no `version` line. Homebrew reads it from the URL, and `brew audit` rejects a redundant one.

## Checks

CI (`.github/workflows/ci.yml`) runs `brew style` and `brew audit --strict --online` once for all platforms, then `brew install` and `brew test` for every formula on macOS and Linux, x64 and arm64. With Homebrew installed, run the same commands against `kirchdev/tap`.

## Conventions

- Conventional Commits. A version update reads `feat(<formula>): update to X.Y.Z`.
- Actions are pinned to a commit SHA with the version as a comment. Dependabot covers GitHub Actions only.
- `.claude/settings.json` and `.codex/rules/default.rules` carry the same block list and change together.
