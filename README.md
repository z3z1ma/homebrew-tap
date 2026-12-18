# Apple Pi Homebrew tap

Choose one [Apple Pi](https://github.com/z3z1ma/apple-pi) package. Both install the `apple-pi` command and track [GitHub releases](https://github.com/z3z1ma/apple-pi/releases), including prereleases. The Mac CLI formula works without Developer ID signing. Gatekeeper may block the desktop app if it isn’t notarized.

## CLI and browser workspace

For macOS and Linux on ARM64 or x86-64. A “Treating … as a formula” warning is expected; use `--formula` to silence it. On WSL2 run these commands inside the Linux distribution. If a browser doesn’t open, use the private sign-in URL in your Windows browser. See [requirements and WSL2 notes](https://github.com/z3z1ma/apple-pi/blob/main/docs/releases.md#homebrew).

```sh
brew install z3z1ma/tap/apple-pi
apple-pi
```

## Mac desktop app and CLI

On Apple silicon or Intel, install this **instead** of the formula:

```sh
brew install --cask z3z1ma/tap/apple-pi
```

## Trust and updates

This is a third-party tap. If prompted, review the [formula](Formula/apple-pi.rb), [cask](Casks/apple-pi.rb) and [release process](https://github.com/z3z1ma/apple-pi/blob/main/docs/releases.md) before using `brew trust --tap z3z1ma/tap`.

Stop the host or quit the app, run `brew update`, then use `brew upgrade --formula z3z1ma/tap/apple-pi` or `brew upgrade --cask z3z1ma/tap/apple-pi`. Replace `upgrade` with `uninstall` to remove the package. This leaves your workspaces and Pi credentials alone.

The Apple Pi release workflow maintains both packages. Report issues in [apple-pi](https://github.com/z3z1ma/apple-pi/issues).
