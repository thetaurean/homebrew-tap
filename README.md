# thetaurean/homebrew-tap

Personal Homebrew tap hosting source-built tools.

## Formulae

### `zellij-gabi`

Patched [zellij](https://github.com/zellij-org/zellij) with explicit-target pane primitives (`new-pane --target-pane`, `move-pane --to-pane-id`, `close-pane --absorb-to`), built from [thetaurean/zellij](https://github.com/thetaurean/zellij). See the fork for the patch list and upstream PR strategy.

**Status:** in development. No stable release tagged yet — HEAD-only installs until `v0.44.3-gabi.1` ships.

```sh
brew tap thetaurean/tap
brew install --HEAD thetaurean/tap/zellij-gabi
```

Installs as `zellij-gabi` so it coexists with a vanilla `zellij` install.

## Planned

- `gabi` — the gabi CLI itself, with an auto-dependency on `zellij-gabi`.
