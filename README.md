# Kaushal’s Homebrew tap

## OsmoGrep

Terminal coding agent. Apple Silicon Mac and Linux x64 (glibc 2.35+); Node.js is installed as a dependency for the terminal renderer.

```sh
brew install kaushal07wick/tap/osmogrep
osmogrep
```

If Homebrew asks for trust first, use `brew trust --formula kaushal07wick/tap/osmogrep`.

Update with `brew upgrade kaushal07wick/tap/osmogrep`. Configure your model locally or use `/login` inside the TUI. The formula uses versioned GitHub release binaries with SHA-256 verification. Intel Mac users can build from source.

## Antimatter

A native terminal workspace with Ghostty terminals, project files, browser panes and Git tools. Requires **Apple silicon and macOS 14 or later**.

```sh
brew install kaushal07wick/tap/antimatter
open -a Antimatter
```

The app is ad hoc signed and lacks Apple notarization. macOS may ask for approval on first launch.

Save your work before updating. Choose **Antimatter → Check for Updates…** or quit the app and run the following commands.

```sh
brew update
brew upgrade --greedy antimatter
```

[Downloads and release notes](https://github.com/kaushal07wick/antimatter-releases/releases) · [Homebrew tap documentation](https://docs.brew.sh/Taps)
