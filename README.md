# Apple Pi Homebrew tap

[Apple Pi](https://github.com/z3z1ma/apple-pi) for Apple silicon Macs. This is a third-party tap. The cask becomes available after [the first release](https://github.com/z3z1ma/apple-pi/releases) has been published and verified.

**Experimental:** Check the release notes for signing status. Gatekeeper may block unsigned builds. The bundled Bun runtime has a known SQLite limitation; [use the Node CLI](https://github.com/z3z1ma/apple-pi#readme) for important workspaces. Do not install both CLIs into the same prefix.

```sh
brew tap z3z1ma/tap
brew install --cask z3z1ma/tap/apple-pi
```

This installs `Apple Pi.app` and links its bundled `apple-pi` command. If prompted to trust the tap, first review [the cask](https://github.com/z3z1ma/homebrew-tap/tree/main/Casks) and the [release process](https://github.com/z3z1ma/apple-pi/blob/main/docs/releases.md).

Quit the app before upgrading or removing it:

```sh
brew update
brew upgrade --cask z3z1ma/tap/apple-pi
brew uninstall --cask z3z1ma/tap/apple-pi
```

Uninstalling leaves your workspaces and Pi credentials alone. The Apple Pi release workflow maintains `Casks/apple-pi.rb` here. Report issues in [apple-pi](https://github.com/z3z1ma/apple-pi/issues).
