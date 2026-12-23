# KernID Homebrew Tap

Official Homebrew tap for the [kernid CLI](https://kernid.com/cli/) — offline-first EU CRA SBOM, ELF/DWARF reachability VEX, and vulnerability analysis tool.

## Install (macOS & Linux)

```bash
brew install kernid-sec/tap/kernid
```

Or tap first:

```bash
brew tap kernid-sec/tap
brew install kernid
```

## Upgrade

```bash
brew update && brew upgrade kernid
```

## Verify

```bash
kernid version
kernid db info --offline
```
