<div align="center">

# 🍺 homebrew-tap

**The Homebrew formulae of kirchDev command line tools**

</div>

---

```bash
brew install kirchdev/tap/forgemap
```

The full name taps this repository and trusts only that formula.

## 📦 Formulae

| Formula                         | What it installs                                                                                              |
| :------------------------------ | :------------------------------------------------------------------------------------------------------------ |
| [`forgemap`](Formula/forgemap.rb) | [forgemap](https://github.com/kirchDev/forgemap), a CLI for local repositories grouped by forge and namespace |

Each formula installs the release binary of its project on macOS and Linux, x64 and arm64. Homebrew checks the download against the SHA-256 in the formula.

## 🔄 Update

```bash
brew update && brew upgrade kirchdev/tap/forgemap
```

## ⚙️ How a formula is updated

This repository has no releases of its own. Once a forgemap release is public, its [release workflow](https://github.com/kirchDev/forgemap/blob/main/.github/workflows/release.yml) verifies the signed archives and commits the new version and checksums to `main` as the release bot. [CI](.github/workflows/ci.yml) then audits the formula and installs it on all four platforms.

## 🤝 Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). A bug in the tool itself belongs in the tool's own repository.

## 📄 License

[MIT](LICENSE) © [Titus Kirch](https://github.com/TitusKirch/) / [IT-Dienstleistungen Titus Kirch](https://kirch.dev)
