# bsns-casual/homebrew-tap

```sh
brew install bsns-casual/tap/comic-renamer
brew install bsns-casual/tap/claude-usage
```

[comic-renamer](https://github.com/bsns-casual/comic-renamer) renames comic
files bought in distributor bundles into the layout a comic library app
expects. macOS only.

[claude-usage](https://github.com/bsns-casual/claude-usage) shows how full each
5-hour Claude cycle got, day by day. macOS only. It's plain JavaScript, so it
runs on Homebrew's `node` with nothing to build.

`comic-renamer` ships a prebuilt universal2 binary rather than building from
source: the compile takes about 20 seconds, and `depends_on "rust" => :build`
would have brew download a toolchain to produce a 6.9 MB binary. A formula's
tarball is fetched with curl and is not quarantined, which a cask would be.

The `sha256` is GitHub's own published digest for the release asset. Note that
`gzip` records an mtime, so a rebuilt tarball of identical code hashes
differently — take the value from the release that is actually published.
