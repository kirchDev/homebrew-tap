# Security Policy

## Scope

This repository holds Homebrew formulae and the workflow that checks them. The supported version is the tip of `main`.

Report a vulnerability in an installed tool to that tool's repository, for example [forgemap](https://github.com/kirchDev/forgemap/security/policy).

## Reporting a Vulnerability

**Please do not file a public GitHub issue for security problems.**

Examples for this repository:

- A formula that downloads from the wrong place or carries a wrong checksum.
- A workflow with overly broad permissions or a leaked credential.

Use one of the following private channels:

1. **GitHub Private Vulnerability Reporting** (preferred): open a private advisory at <https://github.com/kirchDev/homebrew-tap/security/advisories/new>.
2. **Email**: [titus.kirch@kirch.dev](mailto:titus.kirch@kirch.dev). PGP available on request.

Please include:

- A description of the vulnerability and its impact.
- Steps to reproduce.
- Any suggested fix, if you have one.

### What to expect

| Stage                        | Target timeline                                   |
| :--------------------------- | :------------------------------------------------ |
| Acknowledgement of report    | within **3 business days**                        |
| Initial assessment & triage  | within **7 business days**                        |
| Fix on `main` (if accepted)  | depends on severity — critical issues prioritised |
| Public disclosure & advisory | coordinated with reporter after the patch ships   |

## Credit

Reporters who follow this process responsibly are credited in the corresponding GitHub Security Advisory, unless they prefer to remain anonymous.

---

Maintained by [Titus Kirch](https://github.com/TitusKirch/) / [IT-Dienstleistungen Titus Kirch](https://kirch.dev).
