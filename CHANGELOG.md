# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog 2.0.0](https://keepachangelog.com/en/2.0.0/),
and this project adheres to [Semantic Versioning 2.0.0](https://semver.org/spec/v2.0.0.html).

Releases use the date-build scheme:

- `vMAJOR.MINOR.YYYYMMDD-N`: prerelease; N is the build number within
  the calendar day.
- `vMAJOR.MINOR.YYYYMMDD`: stable release; no suffix, supersedes the
  prereleases of that date.

## [Unreleased]

### Security

- GO-2026-7052 / CVE-2026-97047: excessive CPU usage in `ReverseProxy`
  when forwarding many trailers (`net/http/httputil`). Reachable from
  this module on Go 1.27.4. Fixed by raising the minimum Go to 1.27.5
  (Go 1.27.5 and 1.26.12, released 2026-12-08). The same advisory also
  affects `golang.org/x/net` before v0.64.0; `golang.org/x/net` is
  bumped from v0.63.0 to v0.65.0.
- GO-2026-7051 / CVE-2026-97044: excessive CPU consumption in IDNA
  processing in `net/http`. Reachable from this module on Go 1.27.4.
  Fixed by raising the minimum Go to 1.27.5. The same advisory also
  affects `golang.org/x/net` before v0.64.0, covered by the bump to
  v0.65.0.
- GO-2026-7049 / CVE-2026-97053: HTTPS proxy HTTP/2 connection pooled
  under the target authority in `net/http`. Reachable from this module
  on Go 1.27.4. Fixed by raising the minimum Go to 1.27.5.
- GO-2026-7038 / CVE-2026-97050: excessive memory consumption from
  unused JSON errors while decoding in `encoding/json`. Reachable from
  this module on Go 1.27.4. Fixed by raising the minimum Go to 1.27.5.
- With Go 1.27.5 and `golang.org/x/net` v0.65.0, `govulncheck` v1.11.0
  reports 0 vulnerabilities for this module.

- GO-2026-6859 / CVE-2026-97054: HTTP/1 server crash due to a
  `MaxBytesReader` header race in `net/http`. Fixed by raising the
  minimum Go to 1.27.4 (the fix first shipped in Go 1.26.11 and
  1.27.4, both released 2026-11-10).
- The Go 1.24 standard library that the previous floor allowed is out
  of support and carried a backlog of advisories that `govulncheck`
  v1.10.0 reported as reachable from this module (25 under go1.24.13,
  0 under go1.27.4). The floor raise clears all of them:
  - `net/http`: GO-2026-6613 / CVE-2026-94439, GO-2026-6605 /
    CVE-2026-56866, GO-2026-6089 / CVE-2026-56853.
  - `crypto/tls`: GO-2026-6607 / CVE-2026-97031, GO-2026-6090 /
    CVE-2026-56862, GO-2026-5856 / CVE-2026-42505, GO-2026-4870 /
    CVE-2026-32283.
  - `crypto/x509`: GO-2026-6809 / CVE-2026-111943, GO-2026-5037 /
    CVE-2026-27145, GO-2026-4947 / CVE-2026-32280, GO-2026-4946 /
    CVE-2026-32281.
  - `net/textproto`: GO-2026-6608 / CVE-2026-94440, GO-2026-5039 /
    CVE-2026-42507.
  - `net/url`: GO-2026-6218 / CVE-2026-56860, GO-2026-4601 /
    CVE-2026-25679.
  - `encoding/asn1`: GO-2026-5972 / CVE-2026-33818.
  - `net`: GO-2026-4971 / CVE-2026-39836.
  - `golang.org/x/net` code bundled into the standard library:
    GO-2026-6617 / CVE-2026-97032, GO-2026-6612 / CVE-2026-78663,
    GO-2026-6611 / CVE-2026-78669, GO-2026-6610 / CVE-2026-78660,
    GO-2026-6603 / CVE-2026-78659, GO-2026-5026 / CVE-2026-39821,
    GO-2026-4918 / CVE-2026-33814.
- `golang.org/x/net` bumped from v0.46.0 to v0.63.0, which includes
  the fixes for 15 module-level advisories present in v0.46.0:
  GO-2026-4918, GO-2026-5025, GO-2026-5026, GO-2026-5027,
  GO-2026-5028, GO-2026-5029, GO-2026-5030, GO-2026-5942,
  GO-2026-6603, GO-2026-6610, GO-2026-6611, GO-2026-6612,
  GO-2026-6617, GO-2026-6860, and GO-2026-6866 (all fixed in v0.62.0
  or earlier). `govulncheck` did not report any of them as reachable
  from this module (only `x/net/proxy` is imported), so this is
  defense in depth.

### Changed

- **Breaking:** the minimum Go version is now 1.27.5 (`go 1.27.5` in
  `go.mod`, previously `go 1.27.4`). Because `tg-notify` is also an
  importable library, this applies to consumers too. To upgrade,
  install Go 1.27.5 or newer, or keep the default `GOTOOLCHAIN=auto`
  so the `go` command downloads the required toolchain automatically.
  With `GOTOOLCHAIN=local` on Go 1.27.4 or older, the build fails
  until the toolchain is updated. `CONTRIBUTING.md` now states the
  Go 1.27.5 requirement.
- GitLab CI (`GO_IMAGE`) and the e2e Docker build stages now use
  `golang:1.27.5` pinned by multi-arch index digest
  (`sha256:6d027efad34ec364b07fab03a7e27202f8be911509c6145fd7c35cdc5f251f3c`)
  instead of `golang:1.27.4`.

- The e2e runtime image `alpine:3.25` digest pin is refreshed from
  `sha256:69447917...` (Alpine 3.25.0) to `sha256:deacde40...`
  (Alpine 3.25.1).
- The GitLab CI `release` job image moves from GitLab CLI `v1.135.0`
  to `v1.140.0`, pinned by multi-arch index digest.
- The Makefile's pinned tools are updated: `golangci-lint` v2.15.0 to
  v2.16.0, `govulncheck` v1.10.0 to v1.11.0, and `deadcode`
  (`golang.org/x/tools`) v0.53.0 to v0.54.0.
- **Breaking:** the minimum Go version is now 1.27.4 (`go 1.27.4` in
  `go.mod`, previously `go 1.24.0`). Because `tg-notify` is also an
  importable library, this applies to consumers too. To upgrade:
  - Install Go 1.27.4 or newer, or keep the default
    `GOTOOLCHAIN=auto` so the `go` command (Go 1.21 or newer)
    downloads the required toolchain automatically. With
    `GOTOOLCHAIN=local`, or a Go older than 1.21, the build fails
    until the toolchain is updated.
  - Importers get their own `go` directive raised to at least
    `1.27.4` by `go get gitlab.com/lyoneel/tg-notify@<version>`
    once a release including this change is tagged.
  - Pipelines that build from source need a Go 1.27.4 image or
    runner (`golang:1.27.4`). Prebuilt release binaries need no Go
    toolchain.
- GitLab CI and the e2e Docker images now use `golang:1.27.4` pinned
  by multi-arch index digest instead of the floating `golang:1.24`,
  and the e2e runtime image moved from `alpine:3.20` to `alpine:3.24`,
  also pinned by digest.
- `CONTRIBUTING.md` now states the Go 1.27.4 requirement.
- CI and supply-chain hardening, with no change to the library or CLI:
  - The GitLab CI `release` job image moved from
    `registry.gitlab.com/gitlab-org/cli:latest` to `v1.135.0`, pinned
    by multi-arch index digest.
  - The `build-test` job now also runs on tag pipelines, so release
    tags are gated by the test job.
  - The Makefile no longer installs `@latest` tools: `golangci-lint`
    v2.15.0, `govulncheck` v1.10.0, and `deadcode` (`golang.org/x/tools`)
    v0.53.0 are pinned in version variables, and the new `make tools`
    target installs them.
  - The e2e Compose images `ubuntu/squid` (squid 6.13) and
    `serjs/go-socks5-proxy` are pinned by multi-arch index digest, and
    the e2e runtime image moved from `alpine:3.24` to `alpine:3.25`,
    pinned by digest.

## [1.4.20260917] - 2026-09-17

### Changed

- Repository renamed to `tg-notify` on both GitLab and GitHub; the
  module path is `gitlab.com/lyoneel/tg-notify` and the install line
  stays `go install gitlab.com/lyoneel/tg-notify/cmd/tg-notify@latest`.

### Fixed

- The v1.3.20260916 tag still declared the superseded `tgnotify`
  module path, so `go install ...@latest` failed with a module path
  mismatch; this release publishes the renamed path.

## [1.3.20260916] - 2026-09-16

### Added

- Go library: the Bot API client is now the importable root package
  `tgnotify` (previously `internal/telegram`), with an options-style
  send API (`SendOptions`, `NewSendOptions` with `WithParseMode`,
  `WithReplyTo`, `WithSilent`, `WithCaption`) alongside the positional
  methods, and `Opts` variants for every send method
  (`SendMessageOpts`, `SendFileOpts`, `SendFileByURLOpts`,
  `SendFileByIDOpts`, `SendMediaGroupOpts`).
- Library retry policy (`RetryPolicy`, `SetRetryPolicy`): enabled by
  default with the CLI values (60 transient retries, 2s base wait,
  429 `retry_after` honored), progress routed through an injectable
  `Logger`, silent by default.
- `FromEnv` resolves `TELEGRAM_BOT_TOKEN`, `TELEGRAM_CHAT_ID`,
  `TELEGRAM_BASE_URL`, and `TELEGRAM_PROXY` into a ready bot and chat
  ID.
- Client-side payload limits (`MaxMessageRunes` 4096,
  `MaxCaptionRunes` 1024) and token scrubbing on transport errors.
- Godoc `Example` functions for the three send styles.

### Changed

- Repository and module renamed to the then-current `tgnotify` slug;
  the install line is now
  `go install gitlab.com/lyoneel/tg-notify/cmd/tg-notify@latest`.
- The CLI retry handling now runs through the library policy; flags
  `--no-retry`, `--retries`, and `--base-wait` keep their exact
  behavior and output.

## [1.1.20260825] - 2026-08-25

### Added

- Spanish, Italian, and Portuguese README translations, with a language
  bar at the top of each README.
- Release download documentation in every README, including the Windows
  steps, covering the binaries published by the CI release jobs.
- End-to-end proxy tests: message, file, album, `--whoami`, and
  `--discover-chat-id` sends go through recording HTTP, HTTPS, and
  SOCKS5 proxies, and every request and response is asserted; a Docker
  Compose smoke stack (`make e2e-docker`) exercises the same flows
  through Squid and a third-party SOCKS5 proxy, with a manual runbook
  in `docs/manual-proxy-e2e.md`.
- Test coverage reporting on merge requests from the Go test Cobertura
  profile.

## [1.0.20260825] - 2026-08-25

### Added

- `--silent`/`-S` delivers messages, files, URLs, file-ids, and albums
  with `disable_notification`, so notifications arrive without buzzing
  the recipient's phone.
- `--proxy`/`-P` (or `TELEGRAM_PROXY`) routes every request through an HTTP,
  HTTPS, SOCKS5, or SOCKS5h proxy, overriding the standard
  `HTTP_PROXY`/`HTTPS_PROXY`/`NO_PROXY` settings.
- `--base-url`/`-U` (or `TELEGRAM_BASE_URL`) targets a self-hosted Bot API
  server, raising the local upload limit to 2000 MB for all types.
- `--completion`/`-A bash|zsh|fish` prints a shell completion script.
- `--dry-run`/`-D` prints the resolved request (method, chat ID, type, size,
  caption) without sending and without leaking the token; works with
  `--json`.
- Optional `./.env` loading at startup; file values only fill variables
  not already present in the environment, and flags still win.
- `--retries`/`-R` and `--base-wait`/`-B` flags override the transient
  retry count and the first backoff wait.
- Message text can now be read from stdin when neither `--message` nor
  a positional argument is given, enabling shell pipelines.
- `--reply-to` sets `reply_to_message_id` on messages and files.
- `--whoami` prints the bot's identity via `getMe`, validating the token.
- `--json` prints machine-readable JSON (`message_id` / `message_ids`).
- `--album`/`-a` sends a photo/video album (sendMediaGroup), 2-10 items
  from local paths or URLs; trailing positional arguments are treated
  as additional album items.
- `--reply-to` is now honoured by album sends.
- `--offset`/`-o` skips updates before the given ID in
  `--discover-chat-id`; `--json` also applies to `--discover-chat-id`.
- `--no-trim` preserves leading/trailing whitespace in a piped message.
- `animation` and `sticker` file types for GIFs and stickers.

### Changed

- Repository moved to GitLab as the primary host: module path is now
  `gitlab.com/lyoneel/tg-notify`, so the tool installs with
  `go install gitlab.com/lyoneel/tg-notify/cmd/tg-notify@latest`.
  `golang.org/x/net/proxy` is the first external dependency, added for
  SOCKS5 proxy support.
- The CLI now retries up to 60 times with exponential backoff and
  jitter on transient failures (network timeouts, connection errors,
  HTTP 5xx) in addition to the existing 429 retry-once; `--no-retry`
  disables both; `--discover-chat-id` shares the retry policy.

### Fixed

- Album files are pre-validated, and filesystem errors no longer count
  as transient, so a missing album file fails fast instead of retrying.
- A bare `tg-notify` on a terminal now prints usage instead of waiting
  forever for piped input; piped/redirected input still works.
- `--reply-to` and `--offset` reject negative values.
- Flags that do not apply to the selected mode (e.g. a message with
  `--whoami`, or `--offset` without `--discover-chat-id`) are rejected
  with an error instead of being silently ignored.

## [1.0.20260820] - 2026-08-20

### Added

- Shorthand flags for every option: `-u` (`--url`), `-t` (`--type`),
  `-F` (`--file-id`), `-p` (`--parse-mode`), `-T` (`--token`),
  `-C` (`--chat-id`), `-n` (`--no-retry`), `-d`
  (`--discover-chat-id`), and `-v` (`--version`).
- Typo aliases accepted but not shown in help: `--fileid`, `--chatid`,
  `--parsemode`, `--noretry`, `--discoverchatid`.

### Changed

- Repository and module renamed from `tg-notify-cli` to `tg-notify`:
  the module path is now `gitlab.com/lyoneel/tg-notify` and the repo is
  `lyoneel/tg-notify`.
- `--help`/`-h` prints usage to stdout and exits 0 instead of failing
  with `flag: help requested`.
- Help output lists each flag on its own line with a one-line
  description.
- `-version` replaced by `-v`/`--version`; the old `-version` spelling
  is rejected.

## [0.2.20260817-6] - 2026-08-17

### Changed

- Positional text with a file flag now becomes the file caption:
  `tg-notify "caption" -f shot.png`. It conflicts with `--caption` and
  `--message`, which are rejected with an error.

## [0.2.20260817-5] - 2026-08-17

### Added

- Automatic version stamping: `make build` injects
  `git describe --tags --always --dirty`, and `-version` falls back to
  the module version or VCS revision from the embedded build info, so
  `go install` and plain `go build` binaries report a version without
  any manual ldflags literal.

## [0.2.20260817-4] - 2026-08-17

### Changed

- Module path renamed from `tg-notify-cli` to
  `gitlab.com/lyoneel/tg-notify-cli` so the tool installs directly with
  `go install gitlab.com/lyoneel/tg-notify-cli/cmd/tg-notify@latest`; no
  clone needed.

## [0.2.20260817-3] - 2026-08-17

### Changed

- Moved the binary package to `cmd/tg-notify/` so the tool installs
  with `go install ./cmd/tg-notify` from a repository clone; the
  Makefile (`MAIN_PKG`) and both CI pipelines follow.
- README: rewritten opening paragraph describing what the tool is, and
  a new Installation section with `go install` first.

## [0.2.20260817-2] - 2026-08-17

### Changed

- Flat command line: the `message`, `file`, and `discover-chat-id`
  subcommands are gone. Mode is now chosen by flags: `-f`/`--file`,
  `--url`, or `--file-id` sends a file; `--discover-chat-id` prints the
  chat ID; otherwise the positional text or `-m`/`--message` is sent as
  a message.
- Added `-f` shorthand for `--file`; `-m` and `-c` shorthands kept.
- Flags parse anywhere on the command line, including after positional
  arguments.
- Multi-word positional text is rejected with a hint to quote it,
  instead of silently sending only the first word.

### Fixed

- Error output scrubs the bot token out of Bot API URLs, so a network
  error can no longer print the token.

## [0.2.20260817-1] - 2026-08-17

### Added

- Subcommands `message`, `file`, and `discover-chat-id`, with a bare
  positional argument still treated as message text for backwards
  compatibility.
- File sending: local uploads (multipart), remote URLs, and resends by
  Telegram `file_id`; auto-detection of photo/document/audio/video/
  voice from extension and MIME type with client-side size limits
  (10 MB photos, 50 MB others).
- Parse modes `MarkdownV2` and `HTML` via `--parse-mode` (default:
  plain text).
- Auto-retry once on 429 rate limits using the API's `retry_after`
  value; disable with `--no-retry`.
- Real error handling: failures print `Failed: <reason>` to stderr and
  exit 1; success prints `Sent (message_id: <id>)`.
- `-version` flag backed by an ldflags-injectable version variable.
- Unit tests for the Telegram client (request encoding, success and
  error parsing, 429 retry metadata, multipart uploads, type
  detection, size limits).

### Changed

- Chat ID is handled as a string, so large and negative group IDs
  (e.g. `-1001234567890`) work.

### Removed

- The `github.com/mymmrac/telego` dependency and all of its transitive
  dependencies; the Telegram Bot API client now lives in
  `internal/telegram` and uses only the Go standard library. The module
  has no `require` block and no `go.sum` anymore.

### Fixed

- Missing message argument no longer panics; it exits 1 with a clear
  error.
- Delivery failures are no longer silent: the API response is checked
  and reported.
- The always-on debug logger that could leak the bot token is gone; no
  request/response logging remains.

## [0.1.20260815-1] - 2026-08-15

### Added

- Makefile from the workspace app template: build, run, test, quality,
  and clean targets.
- docs/ with Go guidelines references and Makefile templates.
- .editorconfig and .gitignore from the workspace template.
- Workspace AGENTS.md references and loading rules.

### Changed

- Renamed repository, module, and binary to tg-notify-cli / tg-notify.
- `make run` builds the binary and executes it with the passed message,
  replacing the shell wrappers.
- `make clean` removes build artifacts while keeping the build/
  directory and its .gitkeep.
- Environment variables renamed to match the tg-notify skill:
  `TELEGRAM_BOT_TOKEN` and `TELEGRAM_CHAT_ID`.

### Removed

- send-msg.sh and send-msg.bat (replaced by the Makefile).
- build/ly-bot-notify.exe stale committed binary.

[Unreleased]: https://gitlab.com/lyoneel/tg-notify/-/compare/v1.4.20260917...HEAD
[1.4.20260917]: https://gitlab.com/lyoneel/tg-notify/-/compare/v1.3.20260916...v1.4.20260917
[1.3.20260916]: https://gitlab.com/lyoneel/tg-notify/-/compare/v1.1.20260825...v1.3.20260916
[1.1.20260825]: https://gitlab.com/lyoneel/tg-notify/-/compare/v1.0.20260825...v1.1.20260825
[1.0.20260825]: https://gitlab.com/lyoneel/tg-notify/-/tags/v1.0.20260825
