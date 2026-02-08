# homebrew-tap

Homebrew formulae for [Unbeatable Software](https://github.com/unbtbl).

## Installation

```bash
brew tap unbtbl/tap
brew install swift-llm-docs
```

## Formulae

| Formula | Description |
|---------|-------------|
| `swift-llm-docs` | Generate LLM-friendly Markdown documentation from Swift package dependencies |

## Maintenance

### How releases work

Releases are fully automated. The flow:

1. In the [swift-llm-docs](https://github.com/unbtbl/swift-llm-docs) repo, push a version tag: `git tag v0.1.1 && git push --tags`
2. The `release.yml` workflow in that repo builds `swift-llm-docs` + `swift-docc`, bundles them into a tarball, and creates a GitHub Release
3. The same workflow then updates the formula in this repo with the new version, URL, and SHA256

**No manual formula updates are needed.** Everything is driven by tagging in the main repo.

### What's in the binary release

Each release tarball contains:
- `bin/swift-llm-docs` — the main binary
- `bin/docc` — pre-built DocC (so users don't need to build it on first run)
- `licenses/swift-llm-docs/LICENSE` — Apache 2.0 license for swift-llm-docs
- `licenses/swift-docc/LICENSE.txt` — Apache 2.0 license for swift-docc
- `licenses/swift-docc/NOTICE.txt` — swift-docc third-party notices (required by Apache 2.0)

### Bundled docc naming

The bundled `docc` binary is installed as `swift-llm-docs-docc` to avoid conflicts with any system-installed DocC. The `swift-llm-docs` binary looks for `swift-llm-docs-docc` next to itself before falling back to building DocC from source.

### Requirements

- macOS with Apple Silicon (arm64)
- The formula currently only ships arm64 binaries. x86_64 can be added by extending the release workflow and formula.

### Secrets

The `swift-llm-docs` repo needs a `HOMEBREW_TAP_TOKEN` secret — a GitHub PAT with `repo` scope that can push to this repo.
