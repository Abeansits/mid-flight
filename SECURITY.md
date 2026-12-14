# Security policy

## Supported versions

Only the latest release gets security fixes. See the [releases page](https://github.com/Abeansits/mid-flight/releases) for the current version.

| Version | Supported |
| --- | --- |
| Latest release | Yes |
| Older releases | No |

## Reporting a vulnerability

Please do not open a public issue for a security problem.

Report it privately through GitHub Security Advisories: open the repository's [Security tab](https://github.com/Abeansits/mid-flight/security) and choose **Report a vulnerability**. If that button is not shown, open a public issue that asks for a private contact channel, without any details of the problem.

Please include:

- the `midflight --version` output and how you installed it (Homebrew, Claude Code plugin, or a clone)
- the provider and host involved, if any
- steps to reproduce, and the impact you see

You should get a reply on the advisory. Fixes ship in a new release.

## Scope notes

MidFlight runs provider CLIs (`codex`, `agy`, `gemini`, `opencode`, `oz`, `grok`, `claude`, `fm`) that you install and authenticate yourself. Problems in those CLIs belong to their own projects. Problems in how MidFlight calls them, stages files, or handles their output belong here.
