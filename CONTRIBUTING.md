# Contributing to MidFlight

Thanks for helping. Bug reports, fixes, docs, and new host or provider support are welcome.

## Before you start

- Search [open and closed issues](https://github.com/Abeansits/mid-flight/issues?q=) before filing a new one.
- For a larger change, open an issue first so the approach can be agreed before you write code.
- Out of scope unless asked: automatic background review or hook-based enforcement, and replacing the user's main agent. See [ROADMAP.md](ROADMAP.md).
- Security problems go through [SECURITY.md](SECURITY.md), not a public issue.

## Development setup

MidFlight is Bash. You need:

- `bash` (the scripts support macOS's Bash 3.2 and newer Bash)
- `git`
- `shellcheck` (optional locally; CI installs it and runs it)
- For real consults only: one provider CLI on your `PATH`, authenticated. The tests do not call real providers; they use stubs.

```bash
git clone https://github.com/Abeansits/mid-flight.git
cd mid-flight
./bin/midflight --version
```

To test your working copy from anywhere, put the checkout's `bin/` first on `PATH`:

```bash
export PATH="$PWD/bin:$PATH"
midflight --version
```

The Codex, Grok Build, and Cursor host skills use `midflight` on `PATH` before `MIDFLIGHT_ROOT`. If a Homebrew or other installed `midflight` is on `PATH`, the skills run that copy instead of your checkout unless the checkout's `bin/` comes first. Run the export in the shell that starts the host, then restart the host so it picks up the new `PATH`.

`MIDFLIGHT_ROOT` only tells an already installed skill where a checkout is. It does not install a skill. To install or link a host skill, follow [Install](README.md#install--five-doors-same-engine) in the README.

## Running the tests

```bash
bash tests/run_all.sh
```

`tests/run_all.sh` runs `shellcheck` over the shell scripts when it is installed, then every `tests/query_*.sh`, `tests/cli_*.sh`, and `tests/host_*.sh` file. Run one file directly with `bash tests/cli_help_version.sh`.

Known issue: with shellcheck 0.12 or newer installed locally, `bash tests/run_all.sh` currently stops at `SC2337` warnings in existing test files before it runs the tests. The same warnings are on `main`, and they also make the macos-latest Shell Tests CI job fail until they are fixed in [#97](https://github.com/Abeansits/mid-flight/pull/97). If you hit this, run the test files directly, for example `for t in tests/query_*.sh tests/cli_*.sh tests/host_*.sh; do bash "$t" || break; done`, or run `tests/run_all.sh` with `shellcheck` removed from `PATH` for that command.

To match the CI syntax check:

```bash
find scripts tests -name '*.sh' -print0 | xargs -0 -n1 bash -n
```

The `Shell Tests` workflow (`.github/workflows/shell-tests.yml`) runs on every pull request and on pushes to `main`, on `ubuntu-latest` and `macos-latest`. Please make sure CI is green on your PR.

If you change behavior, add or update a test. If you change a host adapter under `hosts/`, keep the adapters in step; `tests/host_adapter_parity.sh` checks that.

## Pull requests

1. Fork the repo (or create a branch if you have push access) and make a branch from `main`.
2. Keep the change focused. Match the style of the surrounding code and docs.
3. Run `bash tests/run_all.sh` and make sure it passes.
4. Open a pull request against `main` and fill in the PR template: what changed, why, and how you tested it.
5. Link the issue it fixes, if there is one (`Fixes #123`).
6. Address review comments with new commits on the same branch.

Commit messages in this repo use short conventional prefixes such as `feat:`, `fix:`, `chore:`, and `test:`, with a scope where it helps (`fix(cli): ...`).

## Releases

Releases are cut by the maintainer with `scripts/release.sh`:

1. On a working branch, `scripts/release.sh prepare X.Y.Z` bumps the version in `.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json` and commits it. That commit goes through a normal PR.
2. After the PR is merged, from a clean local `main` that matches `origin/main`, `scripts/release.sh publish X.Y.Z` tags `vX.Y.Z` and creates the GitHub release with generated notes. It refuses to run from any other branch or from a dirty or outdated `main`.
3. Homebrew is updated separately. In a follow-up change, `Formula/midflight.rb` gets `url` set to `https://github.com/Abeansits/mid-flight/archive/refs/tags/vX.Y.Z.tar.gz` and `sha256` set to the checksum of that archive. Until that change is on `main`, `brew install` and `brew upgrade` keep serving the previous tag.
4. The release smoke check in the README [Releasing](README.md#releasing) section is run after a release.

## License

By contributing, you agree that your contributions are licensed under the [MIT License](LICENSE).
