# karlhillx Homebrew Tap

Homebrew formulae maintained by [@karlhillx](https://github.com/karlhillx).

## Install

```bash
brew install karlhillx/tap/bb-run
```

Or tap first, then install:

```bash
brew tap karlhillx/tap
brew install bb-run
```

Or in a `brew bundle` `Brewfile`:

```ruby
tap "karlhillx/tap"
brew "bb-run"
```

## Formulae

| Formula | Description |
|---------|-------------|
| [`bb-run`](Formula/bb-run.rb) | Run Bitbucket Pipelines locally in Docker or on your host. See [karlhillx/bb-run](https://github.com/karlhillx/bb-run). |

## Updating a formula

When a new version is published to PyPI, bump the `url` and `sha256` (and any
resource hashes) in the formula. Homebrew can automate this:

```bash
brew bump-formula-pr --strict karlhillx/tap/bb-run \
  --url "https://files.pythonhosted.org/packages/.../bb_run-X.Y.Z.tar.gz"
```

## License

The formulae here are provided under the MIT License, matching the packaged projects.
