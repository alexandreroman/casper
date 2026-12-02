# Changelog

All notable changes to Casper are documented in this file.

The format is based on [Keep a Changelog][keepachangelog], and this project
adheres to [Semantic Versioning][semver]. Entries describe user-visible changes;
CI, test, and documentation-only work is left out.

## [0.4.2] - 2026-12-02

### Changed

- The diff view's syntax highlighting uses highlight.js 11.12.0, with its
  updated language grammars.
- The embedded Ghostty terminal engine is updated to a newer build, bringing
  upstream fixes to text shaping and kitty image placeholders, plus refreshed
  built-in color themes.

### Fixed

- The diff view colors a file's first and last lines even when they start or
  end with whitespace, such as an indented first line, instead of leaving them
  uncolored.
- Opening the diff view on a file, as `casper diff open <file>` does, scrolls
  to that file when scroll bars are set to always show (or on a Mac with a
  mouse and no trackpad), instead of stopping above it when long lines wrap.
- A new workspace starts with the editor picked on the workspace it is created
  from, or on its Space's main workspace, instead of falling back to VS Code or
  taking the editor of a workspace in another Space.

## [0.4.1] - 2026-11-18

### Fixed

- Resizing a terminal, such as by dragging a split divider, no longer leaves
  stale copies of a multi-line shell prompt (Powerlevel10k and the like)
  stacked on screen: the embedded Ghostty terminal engine is updated to a
  build that clears the old prompt before the shell redraws it.

## [0.4.0] - 2026-11-13

### Added

- Programs that use the kitty clipboard protocol (OSC 5522) can read and write
  the clipboard as plain text, under the same rules as OSC 52.

### Changed

- The embedded Ghostty terminal engine is updated to a build past Ghostty
  1.4.0, bringing that release's terminal fixes and improvements to every
  Casper terminal.
- The sidebar's agent status recognizes which agent runs in each terminal —
  Claude Code, Codex or opencode — and reads its screen with that agent's rules
  only, so one agent's on-screen cues no longer pass for another's.
- `casper status get` reports `unknown` for a workspace whose terminals all sit
  at their shell prompt with no agent running.

### Fixed

- A workspace no longer stays on "working" after its agent is killed or exits
  without reporting it: once every terminal is back at its shell prompt, the
  status settles, showing "done" if you were looking elsewhere.

## [0.3.0] - 2026-11-04

### Added

- A Workspace menu, right after the Space menu, gathers everything that acts on
  the selected workspace: New Workspace…, Show in Finder, Open in Editor, Run
  Script, Copy Workspace Path, Copy Branch Name, Merge and Close Workspace… and
  Delete Workspace….
- The View menu offers the standard Show Sidebar / Hide Sidebar item (⌃⌘S),
  and Diff and Browser items that show or hide the inspector panel.
- The Space menu offers Remove Space… for the selected workspace's Space.

### Changed

- A `.casper.json` script — a named command or the `setup` / `teardown` hook —
  opens its terminal as a full-width strip along the bottom of the workspace,
  taking a fifth of its height, instead of splitting the top-left pane in half.
- Menu wording follows macOS conventions. "Show in Finder" opens the enclosing
  folder with the worktree selected, "Create Workspace…" reads "New
  Workspace…", and the title bar's `⋯` menu folds the Diff / Browser control
  into an "Inspector" submenu whose items read "Diff" and "Browser".
- ⌘N creates a workspace, also in a focused terminal; New Space… moves to ⇧⌘N.
- The Edit menu holds only the standard Copy, Paste and Select All.
- Removing a Space, from the Space menu or the sidebar, asks for confirmation.
- Automatic updates run on Sparkle 2.10.1, which no longer installs an update
  prematurely when Casper sits in an NFC-encoded Unicode path.

### Fixed

- The sidebar progress bar fills up to the step in progress, so step 3 of 3
  shows a full bar.
- The diff view's scroll bar stays visible over the pinned file headers.

## [0.2.0] - 2026-10-15

### Added

- A light theme. Casper now follows the system's Light or Dark appearance,
  switching live — sidebar, title bar, diff view and terminals included. The
  terminal's light palette is GitHub Light, and the terminal background matches
  the app's content background in both appearances. An explicit `background` or
  `foreground` in your Ghostty configuration applies in both appearances; use
  `theme = light:…,dark:…` for per-appearance colours.

### Changed

- The commits Casper writes — the merge commit of "Merge and Close" and a new
  Space's first commit — take your Git identity from the `GIT_AUTHOR_*` and
  `GIT_COMMITTER_*` environment variables Casper itself was started with (by
  running its executable from a shell, or set with `launchctl setenv` for a
  Dock launch), and otherwise from `user.name` and `user.email`. When neither
  names anyone, "Merge and Close" refuses to write the merge commit, says why,
  and shows the commands that set one, instead of committing as
  "Casper <casper@localhost>"; when one of those variables is blank or
  malformed, it names that variable instead, and shows both remedies when your
  Git configuration is at fault too. Nothing is deleted.
- Casper expects the casper-skills plugin 0.3.0 or later, and reminds you to
  update an older one.

### Fixed

- A `theme` set in your own Ghostty configuration now applies to Casper's
  terminals when Casper can load it (an absolute path, or a theme in
  `~/.config/ghostty/themes/`); otherwise Casper keeps its light and dark
  themes.
- A terminal that failed to start while your displays were asleep — such as
  the one in a workspace an agent opens with `casper workspace new --command`
  while you are away — now starts on its own once they wake, instead of
  waiting until you select the workspace.
- A failed workspace creation no longer leaves behind Git state that makes the
  next attempt under the same name fail with "directory exists".
- Creating a workspace under a name Git already has a worktree entry for no
  longer deletes that worktree's folder. The error now says so, and suggests
  `git worktree prune` when that worktree was deleted, instead of showing Git's
  "directory exists".
- "Create Workspace…" now says why a workspace could not be created — for
  example a repository with no commits yet — instead of a generic guess.
- A file Casper cannot read no longer blanks the whole diff view; it is listed
  as unreadable, and every other file shows as usual, a renamed file included.
- `casper` commands fail at once instead of hanging for several seconds when
  Casper quit uncleanly and left its socket behind.
- A `casper` command that times out, such as a `casper browser` command on a
  page that does not answer, now fails after its timeout instead of retrying
  for up to a minute.
- The opencode integration reminder no longer claims the plugin is missing
  when `opencode.json` uses Windows line endings and contains a comment.
- A mouse's Back and Forward buttons reach terminal programs as buttons 8 and
  9, as in Ghostty, instead of scrolling them. A mouse's other extra buttons
  reach terminal programs too, numbered as in Ghostty.
- Releasing a right-hand modifier key (Shift, Control, Option or Command) while
  the left one is still held now reaches terminal programs as a release, so a
  program tracking key presses no longer sees that modifier stuck down.
- Moving the window to a display with a different scale no longer leaves the
  terminal sized for the previous display until the window is resized.
- `casper workspace new --base ""` falls back to the space's base branch, as
  if `--base` were omitted, instead of creating a workspace that cannot be
  closed.
- `casper diff open <file>` no longer scrolls to a different changed file that
  shares the name of an unchanged one.
- `casper diff open <file>` scrolls to the file when the inspector was
  collapsed or showing the browser, instead of opening the diff view at the
  top.
- The diff view no longer stops short of a file when a refresh makes the diff
  longer: `casper diff open <file>` on a file that has just changed scrolls all
  the way to it, and the reader stays on their file when the refresh pushes it
  past the previous end.
- The diff view no longer jumps back to a file requested earlier with
  `casper diff open` when it is reopened, and no longer jumps to a requested
  file that only changes later.
- Files with Windows (CRLF) or classic Mac (CR) line endings, or that start or
  end with a blank line, get syntax colours in the diff view.
- `casper browser reload --wait` waits for the reloaded page to finish loading
  instead of returning before the reload has started.
- `casper browser screenshot` with `--width`, `--height` or `--url` no longer
  fails on a page that redirects itself while loading.
- Text that starts with a dash is accepted as a value: `casper progress set
  --label`, `casper notify --message`, `casper info set --message`, the
  `--command` of `casper terminal new` and `casper workspace new`, and
  `casper browser wait --js` no longer reject "- waiting" or "--force flag" as
  a missing value. `--help` or `-h` in place of the value shows the command's
  help.
- `casper terminal new --working-dir` reports an error for a directory that
  does not exist, or a file, instead of opening the terminal somewhere else.
- `casper terminal close` prints the terminal id in lowercase, like every
  other command, even when it was typed in uppercase.
- `casper diff open <file>` accepts a file deleted from the worktree, and
  scrolls the diff to it, instead of answering "file does not exist".

## [0.1.3] - 2026-10-13

### Added

- The buttons in a workspace's title bar now show they are being pressed: the
  button darkens and shrinks slightly until it is released.

### Fixed

- Command-clicking a link in the info panel opens it in the default browser
  again, wherever in the link you click and however long Command was held
  beforehand.

## [0.1.2] - 2026-10-05

### Fixed

- The diff view now shows a renamed file as a single renamed entry,
  `old → new`, instead of a deletion and an addition — including a file moved
  without `git mv`.
- The title-bar diff badge stays visible, as `+0 −0`, when the only change is
  a rename, so the diff view is still one click away.
- Ctrl+Return in a terminal now reaches the program running in it — such as
  Claude Code, which uses it to force-send a message — instead of opening the
  pane's context menu.
- A workspace's scripts can no longer be run while its `setup` script is still
  running: the Run button and the Run Script menu items are disabled meanwhile,
  and `casper run` reports an error. Closing or deleting the workspace in the
  meantime still runs its `teardown` script.

## [0.1.1] - 2026-09-25

### Fixed

- The outdated-integration reminder now also covers opencode installs
  registered from Git or a local checkout — the install the integration
  documents — which previously never reported their version.
- In full screen with the sidebar collapsed, the title bar's trailing controls
  (Merge, Run, Editor, inspector selector) now sit against the right edge
  instead of stopping short of it.

## [0.1.0] - 2026-09-23

Initial release.

### Added

- One terminal workspace per Git worktree, backed by an embedded libghostty
  terminal with tmux-style split panes.
- Per-workspace agent state (`working`, `blocked`, `idle`, `done`, `unknown`,
  `error`) and todo progress bar in the sidebar, inferred from terminal output
  or set through the `casper` CLI.
- Integrations with Claude Code, OpenAI Codex CLI, and opencode through the
  integration plugin.
- A collapsible inspector with a `WKWebView` browser panel and a native diff
  view per workspace.
- A contiguous block of 10 ports reserved per worktree workspace, exposed as
  `CASPER_PORT`.
- Per-repository `.casper.json` configuration: `setup` and `teardown` hooks,
  named commands, and untracked files copied into new worktrees.
- The `casper` CLI to drive workspaces, terminals, the browser panel, the diff
  view, the info panel, and notifications.
- **Open in Editor** for Visual Studio Code, IntelliJ IDEA, and Xcode.
- Automatic updates through Sparkle.

[keepachangelog]: https://keepachangelog.com/en/1.1.0/
[semver]: https://semver.org/spec/v2.0.0.html
[0.4.2]: https://github.com/alexandreroman/casper/compare/v0.4.1...v0.4.2
[0.4.1]: https://github.com/alexandreroman/casper/compare/v0.4.0...v0.4.1
[0.4.0]: https://github.com/alexandreroman/casper/compare/v0.3.0...v0.4.0
[0.3.0]: https://github.com/alexandreroman/casper/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/alexandreroman/casper/compare/v0.1.3...v0.2.0
[0.1.3]: https://github.com/alexandreroman/casper/compare/v0.1.2...v0.1.3
[0.1.2]: https://github.com/alexandreroman/casper/compare/v0.1.1...v0.1.2
[0.1.1]: https://github.com/alexandreroman/casper/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/alexandreroman/casper/releases/tag/v0.1.0
