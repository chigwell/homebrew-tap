# RattleX Homebrew tap

Install the [RattleX](https://rattlex.io/) prerequisite checker on macOS or Linux.

```sh
brew install chigwell/tap/rattlex
rattlex --version
rattlex doctor
```

If Homebrew asks for trust, review [the formula](Formula/rattlex.rb) before approving it.
The formula installs the shell CLI from the versioned [npm archive](https://www.npmjs.com/package/rattlex) and verifies its SHA-256. It needs neither Node.js nor Python.

Run the checks in the environment where you intend to build programs. The compiler requires Linux x86-64 with AVX2, so a native macOS check reports missing prerequisites and exits with status 1. The compiler is installed separately.

## Upgrade

```sh
brew update
brew upgrade chigwell/tap/rattlex
```

## Maintain the formula

For each CLI release, review the published archive and update its versioned URL and SHA-256 in the formula. Run `brew test chigwell/tap/rattlex` after installation. The workflow tests each change on macOS and Linux.
