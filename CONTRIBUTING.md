# Contributing to homebrew-tap

This project follows the [Contributor Covenant Code of Conduct](CODE_OF_CONDUCT.md). By participating, you agree to uphold it.

## Reporting issues

- **Questions, ideas, possible bugs**: the [Discord forum](https://discord.kirch.dev/).
- **A formula does not install or update**: a [Bug report](https://github.com/kirchDev/homebrew-tap/issues/new?template=bug_report.yml).
- **The installed tool misbehaves**: the tool's own repository, for example [forgemap](https://github.com/kirchDev/forgemap/issues).
- **Security vulnerabilities**: **never** a public issue. Follow [SECURITY.md](SECURITY.md).

## Changing a formula

1. Branch off `main` and open the PR against `main`.
2. Check the change with Homebrew. From your clone:

   ```bash
   brew tap kirchdev/tap "$PWD"
   brew trust kirchdev/tap
   brew style kirchdev/tap
   brew audit --strict --online --tap kirchdev/tap
   brew install kirchdev/tap/forgemap
   brew test kirchdev/tap/forgemap
   ```

   `brew tap` clones the committed state, so commit first.

3. Use Conventional Commits and keep one concern per PR.

Versions and checksums come from the release workflow of the packaged project. Please do not open PRs for version updates.

## AI agents

Agent guidance lives in [`AGENTS.md`](AGENTS.md).

## License

By contributing, you agree that your contributions will be licensed under the [MIT License](LICENSE).
