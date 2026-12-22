# Rattlex Homebrew tap

Install the [Rattlex compiler](https://github.com/chigwell/rattlex) and its
matching standard library on Apple Silicon (macOS 15+) or x86-64 Linux with AVX2.

```sh
brew install chigwell/tap/rattlex
rattlex --help
```

The [formula](Formula/rattlex.rb) verifies separate SHA-256 digests for the
source archive and the native compiler. On macOS it also installs the AnTT
dynamic library. To locate the standard library, use
`$(brew --prefix chigwell/tap/rattlex)/libexec/library`.
For a complete checkout with the Bazel module, use the
[release installer](https://github.com/chigwell/rattlex#install-a-release).

## rpack

Install [rpack](https://github.com/chigwell/rpack) to manage Git and local
dependencies for Rattlex projects. [The formula](Formula/rpack.rb) builds a
standalone binary using Rust and a locked dependency graph. Git operations
require Git on PATH.

```sh
brew install chigwell/tap/rpack
rpack --version
rpack --help
```

If Homebrew asks for trust, review each formula before approving it.

## Upgrade

```sh
brew update
brew upgrade chigwell/tap/rattlex
brew upgrade chigwell/tap/rpack
```

## Maintain the formulas

For each compiler release, verify that the tag, both published binaries and the
matching library come from the same release. Update the three URLs and SHA-256
digests together. For rpack, pin the source revision, version and archive digest.
Run `brew test chigwell/tap/rattlex` and `brew test chigwell/tap/rpack` after
installation. The workflow tests each change on macOS and Linux.
