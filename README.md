<div align="center">

# 🍺 homebrew-tap

**The Homebrew formulae of kirchDev command line tools**

</div>

---

```bash
brew install kirchdev/tap/forgemap
brew install kirchdev/tap/gitignore-sync
```

The full name taps this repository and trusts only that formula.

## 📦 Formulae

| Formula                         | What it installs                                                                                              |
| :------------------------------ | :------------------------------------------------------------------------------------------------------------ |
| [`forgemap`](Formula/forgemap.rb) | [forgemap](https://github.com/kirchDev/forgemap), a CLI for local repositories grouped by forge and namespace |
| [`gitignore-sync`](Formula/gitignore-sync.rb) | [gitignore-sync](https://github.com/kirchDev/gitignore-sync), a CLI that keeps the managed part of a `.gitignore` up to date; also installed as `gis` |

Each formula installs the release binary of its project on macOS and Linux, x64 and arm64. Homebrew checks the download against the SHA-256 in the formula.

## 🔄 Update

```bash
brew update && brew upgrade kirchdev/tap/forgemap
```

The same works for every formula here. `forgemap self-update` and `gitignore-sync self-update` run it for you.

## ⚙️ How a formula is updated

This repository has no releases of its own. Once a release of [forgemap](https://github.com/kirchDev/forgemap/blob/main/.github/workflows/release.yml) or [gitignore-sync](https://github.com/kirchDev/gitignore-sync/blob/main/.github/workflows/release.yml) is public, its release workflow verifies the signed archives and commits the new version and checksums to `main` as the release bot. [CI](.github/workflows/ci.yml) then audits the formulae and installs them on all four platforms.

## 🤝 Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). A bug in the tool itself belongs in the tool's own repository.

## 📄 License

[MIT](LICENSE) © [Titus Kirch](https://github.com/TitusKirch/) / [IT-Dienstleistungen Titus Kirch](https://kirch.dev)
