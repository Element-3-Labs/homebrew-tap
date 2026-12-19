# Lithium for Homebrew

The [Lithium](https://lithium.stream) desktop app for macOS, as a Homebrew cask.

```sh
brew trust element-3-labs/tap   # newer Homebrew asks this once for a tap outside Homebrew
brew install --cask element-3-labs/tap/lithium
```

Lithium updates itself; `brew upgrade` works too. This tap follows Lithium's releases within 6 hours:
`.github/workflows/update.yml` takes the cask each release fills from
[`packaging/homebrew`](https://github.com/Element-3-Labs/lithium/tree/main/packaging/homebrew). Open
issues and pull requests in [the Lithium repository](https://github.com/Element-3-Labs/lithium/issues).
