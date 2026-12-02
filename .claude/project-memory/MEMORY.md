# Project Memory

> When a new decision **contradicts** an existing memory note, do NOT silently
> override it. Instead: surface the conflict, quote the existing memory, explain
> how the new decision differs, and ask for explicit confirmation before
> updating. **Do NOT take any action** — no tool calls, no file writes — until
> confirmed.

> **Note wording** — state permanent facts in the present tense. A note read out
> of context must not reveal what it replaces or what just happened. Ban
> narration markers: "now", "no longer", "previously / used to", "reverses /
> replaces", "kept", "changed to", "reintroduce", "the user asked to". Phrase
> prohibitions positively ("the API is versioned under /v2"), not as the
> negation of a former state. Test: remove the note from its context — if a
> sentence only makes sense knowing the prior state, rewrite it.

- [Dependency policy](references/dependency-policy.md) — prefer native macOS APIs; five sanctioned externals, listed
- [libgit2 Swift interop](references/libgit2-swift-interop.md) — Clibgit2 gotchas: no variadic `_v`, pkg-config linking, pointer lifecycle
- [libgit2 misses Apple git's system config](references/libgit2-system-config-search-path.md) — the developer dir answers only as a fallback
- [libgit2 untracked diff content flag](references/libgit2-untracked-content.md) — without the untracked-content flag, text misflags as binary
- [libgit2 linker warning](references/libgit2-linker-warning.md) — the macOS-26-vs-15 ld warning is benign; unsuppressed on purpose
- [Test toolchain](references/test-toolchain.md) — XCTest needs full Xcode; the suite builds in debug only; gotchas
- [Swift toolchain floor](references/swift-toolchain-floor.md) — Swift 6.2 isolated conformances; the Xcode pin stays >= 26
- [macOS 26 appearance is gated on the linked SDK](references/linked-sdk-gates-macos26-appearance.md) — SwiftPM records the deployment target
- [Git workflow](references/git-workflow.md) — explicit authorization before commit, remote or push; plan commits are fine
- [SDD design and plan document location](references/sdd-doc-location.md) — new design/plan docs go in the gitignored `.superpowers/sdd/`
- [English only](references/english-only.md) — all generated text is English; commit subjects use verb + action
- [Swift 6 Network concurrency](references/swift6-network-concurrency.md) — socket classes: `@unchecked Sendable` + serial-queue discipline
- [FSEvents DirectoryWatcher gotchas](references/fsevents-directory-watcher.md) — no IgnoreSelf, canonicalize paths, stop() barriers off-queue only
- [Diff refresh uses two FSEvents watchers](references/diff-refresh-two-watchers.md) — a worktree watcher plus a reflog one, so a commit refreshes
- [Domain CLI and control channel](references/domain-cli-control-channel.md) — per-verb behavior the CLI theme leaves out; adding a verb
- [ArgumentParser Optional default](references/argumentparser-optional-default.md) — a custom `init()` assigning wrapped values crashes `.parse()`
- [ArgumentParser shared run()](references/argumentparser-shared-run.md) — a refining protocol carries the common `run()` and wins
- [App sessions (--session)](references/app-sessions.md) — DEBUG-only `--session <name>` isolates layout, sockets and env
- [CLI availability](references/cli-availability.md) — no global install; PATH injection only, and it can be outranked
- [GhosttyKit / libghostty pin](references/ghosttykit-pin.md) — pinned by revision (fork tags are mutable); GhosttyKit product only
- [Ghostty conditional themes](references/ghostty-conditional-themes.md) — explicit keys beat themes; files re-read per switch; answer RELOAD_CONFIG
- [libghostty initial_input mojibakes non-ASCII](references/ghostty-initial-input-utf8.md) — inject queued input via `ghostty_surface_text`
- [Debug channel and logging gating](references/debug-channel-gating.md) — `#if DEBUG` only, never in release; verbose logs gated
- [Ghostty Metal layer contentsScale](references/ghostty-layer-contents-scale.md) — sync contentsScale to the backing scale or it upscales ×2
- [libghostty Control-combo key encoding](references/ghostty-key-encoding.md) — Ctrl-combos need unshifted_codepoint + a QWERTY-normalized keycode
- [Command key-ups need a local NSEvent monitor](references/ghostty-command-keyup-monitor.md) — AppKit withholds ⌘ keyUp; a monitor sends the release
- [libghostty keybinds shadow the main menu](references/ghostty-keybinds-shadow-the-main-menu.md) — a bound ⌘ combo never reaches the menu item
- [Implementation workflow](references/implementation-workflow.md) — one code-writer per task, review between, commit per task
- [e2e surface creation flakiness](references/e2e-surface-creation-flakiness.md) — null surfaces with displays asleep; wake and poll
- [libghostty clipboard callbacks](references/ghostty-clipboard-callbacks.md) — userdata, length-delimited data, complete-or-deny, action names
- [OSC 52 clipboard writes](references/osc52-clipboard-write-policy.md) — untrusted writes land unprompted; the dormant prompt, the accepted risk
- [OSC 52 clipboard reads](references/osc52-clipboard-read-policy.md) — untrusted reads answered unprompted; `confirmed: true` skips the callback
- [Ghostty option-as-alt](references/ghostty-option-as-alt.md) — translation-mods wiring; the pinned binary's effect is unconfirmed
- [libghostty mouse handling parity](references/ghostty-mouse-parity.md) — multi-click is core-side; shape actions are surface-scoped
- [libghostty scroll mods packed layout](references/ghostty-scroll-mods-layout.md) — opaque `int` = packed i32: precision bit, then momentum
- [Surface view invalidation](references/surface-view-invalidate-before-release.md) — invalidate() before the last reference drops
- [Surface identity](references/surface-identity.md) — a unique, stable `Surface.id` anchors every UI identity
- [Observed startup dependencies](references/observed-startup-dependencies.md) — a startup-set @Observable prop must not be @ObservationIgnored
- [PersistentNSViewHost view ownership](references/persistent-nsview-host-sharing.md) — window membership picks the container holding a shared view
- [Custom resizable inspector panel](references/swiftui-inspector-width.md) — hand-rolled: native .inspector aborts on a macOS 26 drag
- [Intra-app drag pasteboard type](references/intra-app-drag-pasteboard-type.md) — SwiftUI `.onDrop` ignores a code-only UTType
- [Debug screenshot uses ScreenCaptureKit](references/debug-screenshot-screencapturekit.md) — SCScreenshotManager + a screen-recording grant
- [Agents cannot self-verify SwiftUI visual changes](references/agent-visual-verification-limits.md) — subagents lack screen-recording TCC
- [glassEffect renders invisible with a nested Menu](references/glasseffect-nested-menu-invisible.md) — a nested Menu breaks glassEffect compositing
- [Ghostty is the reference implementation](references/ghostty-is-the-reference.md) — match Ghostty's macOS Swift source rather than improvising
- [Cursor management for chrome over the terminal](references/terminal-overlay-cursor.md) — cursorUpdate AND mouseEntered set it; arrow on exit
- [Driving the Casper GUI with synthetic mouse input](references/gui-synthetic-input.md) — debug channel never clicks; use CGEvent on a key window
- [Browser address bar select-all](references/browser-address-bar-select-all.md) — select-all in mouseDown after super, if the selection is empty
- [UNUserNotificationCenter aborts unbundled](references/unusernotificationcenter-unbundled-abort.md) — aborts with no bundle id; guard every path
- [macOS notification sound cache bug](references/macos-notification-sound-cache-bug.md) — a custom sound falls back to default; an OS bug, not code
- [MainActor isolated delegate conformance](references/mainactor-isolated-delegate-conformance.md) — annotate the conformance, not just the class
- [A MainActor member as a default argument](references/mainactor-default-argument-isolation.md) — @MainActor on the parameter; the body drops it
- [Measuring a TUI viewport affordance](references/viewport-affordance-measurement.md) — replay the PTY into a grid; raw greps miss split writes
- [libghostty reads the user's Ghostty config](references/ghostty-user-config-dirs.md) — XDG + com.mitchellh.ghostty, whatever the bundle id
- [Headless merge leaves the base worktree dirty](references/headless-merge-worktree-dirty.md) — read worktree cleanliness before merging, not after
- [Test isolation from Casper socket env vars](references/test-env-socket-isolation.md) — `make test` strips CASPER_* vars so no live env leaks in
- [Socket listen-path vs dial-path resolution](references/socket-listen-vs-dial-path.md) — the env override is dial-side only, never listen-side
- [The idempotent-verb socket retry is deliberate](references/socket-idempotent-retry.md) — a user decision; remove it only after the screenshot loop
- [In-process GhosttySurfaceView e2e harness](references/ghostty-real-surface-e2e-harness.md) — the real-keyDown recipe; fixed settles, not polling
- [SwiftUI owns the main menu](references/swiftui-mainmenu-miniaturize-resync.md) — menus are `.commands`; Services needs a delegate proxy
- [HighlightSwift resource bundle placement](references/highlightswift-resource-bundle.md) — Bundle.module never checks Contents/Resources
- [Main-thread hang watchdog and dump exploitation](references/hang-dump-watchdog.md) — DEBUG-only auto-sampling on a >2s block; how to read a dump
- [Release binary size budget](references/binary-size-budget.md) — the measured levers, which are applied, and which are declined
- [MainRunLoop, the shared modal-proof hop](references/main-run-loop-hop.md) — `MainRunLoop.perform` reaches the main thread behind a modal panel
- [Workspace selection invariant](references/workspace-selection-invariant.md) — a non-empty `spaces` always resolves `selectedWorkspaceID`
- [.casper.json scripts — decisions & invariants](references/repo-config.md) — the child-exit race, the setup gate, the destroy claim
- [Project memory conventions](references/project-memory-conventions.md) — no `casper` filename prefix; status lives in `status.md`
- [Avoid isolated deinit on @MainActor classes](references/isolated-deinit-ci-sigabrt.md) — its back-deploy shim SIGABRTs under XCTest on CI
- [libghostty set_occlusion takes `visible`, not `occluded`](references/ghostty-set-occlusion-visible-polarity.md) — false pauses the render thread
- [Surface focus is first responder AND window key](references/surface-focus-responder-and-key.md) — key loss sends no resign
- [titleCapsule() hit area on title-bar buttons](references/title-capsule-hit-area.md) — apply it inside the Button's label or only the glyph is live
- [Title-bar chips carry no accent colour](references/title-bar-chip-chrome.md) — one neutral palette; inspector tabs are a segmented control
- [Toolbar Labels resolve to icon-only](references/toolbar-label-style.md) — pin `.labelStyle(.titleAndIcon)` or the title is dropped
- [A toolbar group must be told to truncate](references/toolbar-group-truncation.md) — no lineLimit means it wraps mid-word, not truncates
- [Browser automation CLI](references/browser-automation-cli.md) — the automation/scroll/debug verbs, and their off-screen behavior
- [Page-driven navigation in WKWebView](references/webkit-page-driven-navigation.md) — same-document navs need KVO; url flips while provisional
- [Browser ATS disabled app-wide](references/browser-ats-arbitrary-loads.md) — ATS blocks plain-HTTP to public-qualified hostnames
- [SIGBUS guard around libgit2 diff](references/sigbus-guard-diff.md) — an mmap-truncation SIGBUS becomes a graceful throw
- [App icon design and generation pipeline](references/app-icon.md) — SVG → `.icns`, plus a `.icon` → Assets.car (macOS 26 host)
- [Background surface nursery](references/background-surface-nursery.md) — unselected workspaces have no live PTY, so queued work needs it
- [Terminal surfaces need an active display](references/display-sleep-surface-creation.md) — retry on display wake; no vsync-less creation
- [Off-screen host windows stay unordered](references/offscreen-host-windows-unordered.md) — ordering an off-screen window wrecks Mission Control
- [HighlightSwift Highlight() must be reused](references/highlightswift-shared-instance.md) — each one is a new JSContext; reuse the shared instance
- [Headless teardown-hook tests](references/headless-teardown-hook-tests.md) — drive `handleScriptSurfaceExit` for the child exit in XCTest
- [Headless SwiftUI layout smoke tests](references/headless-swiftui-layout-tests.md) — NSHostingView + fittingSize geometry-tests views
- [Testing a guarded no-write](references/observation-tracking-guard-tests.md) — pins that a guarded mutation writes nothing
- [Asserting the session was saved](references/session-save-assertions.md) — flushPendingSave() persists on its own, so it proves only the codec
- [Worktree deletion deletes the directory first](references/worktree-deletion-directory-first.md) — delete the directory, then prune metadata only
- [An IDE re-creates a deleted worktree directory](references/ide-recreates-worktree-directory.md) — `.idea/*` reappears minutes later
- [NSRulerView draws outside its own bounds](references/nsrulerview-unclipped-drawing.md) — nothing clips its draw rects; clip in `draw(_:)`
- [TextKit 2 layout geometry gotchas](references/textkit2-layout-geometry.md) — spacing lives inside layoutFragmentFrame; probes cost more
- [Diff surface data flow](references/diff-surface-data-flow.md) — a revision-keyed property carries the document; events use the controller
- [AttributedString interop limits](references/attributedstring-interop-limits.md) — AppKit-scope colors; exact text; `.utf16` needs macOS 26
- [NSTextStorage attribute writes go in ascending order](references/nstextstorage-attribute-run-order.md) — out-of-order writes go quadratic
- [Rendering-only marks belong outside the text storage](references/rendering-marks-outside-the-text-storage.md) — in the text they poison selection
- [Sticky bars have three invalidation paths](references/sticky-bar-resolution-paths.md) — the anchor restore re-resolves them off the scroll path
- [NSEvent character accessors raise on non-key events](references/nsevent-characters-key-events-only.md) — reading them off `.flagsChanged` raises
- [SwiftUI owns NSWindow.titleVisibility](references/swiftui-owns-window-title-visibility.md) — use `.toolbar(removing: .title)`, not AppKit
- [Control verb exhaustive switch](references/control-verb-exhaustive-switch.md) — a new verb case breaks CasperUI until routed; one commit
- [Link cursor and selection in the info panel](references/nstextview-link-cursor-and-selection.md) — hand cursor and ⌘-click need explicit handling
- [NSTextBlock/NSTextTable borders are unreliable](references/nstextblock-border-unreliable.md) — a set border can draw nothing; avoid needing one
- [Control-socket paths are absolutized CLI-side](references/cli-path-absolutization.md) — the GUI's cwd is `/`, so the CLI absolutizes paths first
- [Sparkle's EdDSA key rotates but never disappears](references/sparkle-eddsa-key.md) — losing the seed strands every installed copy
- [A release is dry-run and signature-checked before tagging](references/release-dry-run.md) — CI never bundles; verify vs SUPublicEDKey
- [GitHub release descriptions are unwrapped](references/github-release-notes-unwrapped.md) — newlines render as breaks; the script joins lines
- [Screen Recording needs an app bundle](references/tcc-screen-recording-needs-a-bundle.md) — a loose signed binary never appears in the list at all
- [inherited_config reports a live font size](references/ghostty-inherited-config-font-size.md) — the read-back font-size persistence rests on
- [Fixed frame swallows inner padding](references/fixed-frame-swallows-inner-padding.md) — `.frame(width:)` reports its size whatever nests inside
- [Line width is measured in characters](references/line-width-in-characters.md) — em dashes are 3 bytes; count characters, not bytes
- [Markdown table columns align by display width](references/table-emoji-column-alignment.md) — ✅ is two columns; the two table checkers conflict
- [Agent integration policy](references/agent-integration-policy.md) — detect and remind only; never write another tool's config
- [Plugin version coupling](references/plugin-version-coupling.md) — two repos; `installed < required`, so upward drift is benign
- [Codex detection caveats](references/codex-detection-caveats.md) — confirmed cache path, hook trust in config.toml, hooks.json false positive
- [Foreground-process identification facts](references/foreground-process-identification.md) — re-measuring agents; real-PTY test traps
- [session.json byte-stable encoding](references/session-json-stable-encoding.md) — `.sortedKeys`; a persisted `Set` encodes sorted
- [Unused-import greps give false positives on extension members](references/unused-import-grep-false-positives.md) — a green build proves nothing
- [Swift text-parsing gotchas](references/swift-text-parsing-gotchas.md) — CRLF is one Character; Swift Regex has no lookbehind
- [Cross-session provenance](references/cross-session-provenance.md) — peer sessions are distinct voices; ask which worktree before trusting state
- [A caller-sized NSTextView must not self-resize](references/nstextview-caller-sized-frame.md) — resizability overrides the assigned frame
- [AppModel encapsulation across extension files](references/appmodel-extension-encapsulation.md) — `private(set)` survives the split via mutators
- [UUID fixtures must carry hex letters](references/uuid-fixture-case-vacuity.md) — a digit-only id makes a case assertion vacuous
- [An empty array casts to any array type](references/empty-array-casts-to-anything.md) — so a `Mirror` absence assertion goes vacuous
- [ScrollView padding and height](references/scrollview-viewport-vs-document.md) — outer padding pads the viewport; pinned height overflows the host
- [CI runners use the legacy scroller style, settled late](references/ci-legacy-scroller-style.md) — clip narrows a turn late; TextKit re-estimates
- [An NSTextTable drops a view back to TextKit 1](references/textkit1-fallback-on-nstexttable.md) — queued at first layout; the engines size it differently
- [Waiting on a main-queue hop in a test](references/main-queue-drain-in-tests.md) — drain to a sentinel; a 10 ms run-loop slice flakes on CI
- [Pane views are threaded by workspace id and layout](references/pane-tree-inputs.md) — a stored `Workspace` re-renders panes on every agent tick
- [DEBUG memory observability](references/memory-observability.md) — weak-ref live-object census + `casper debug memory` + the churn script
- [Only the layout may create a surface view](references/surface-view-layout-membership.md) — a stale `Surface` value must not refill the view cache
- [Shell PATH resolution](references/shell-path-resolution.md) — probe the shell for PATH with every rung, against a monotonic deadline
- [AppKit overflows a SwiftUI toolbar item rather than shrinking it](references/toolbar-overflows-before-squeezing.md) — it judges the previous pass
- [A full-width toolbar item owns the title bar's drag and zoom](references/titlebar-row-window-drag.md) — a layer behind the row carries both
- [A toolbar item ignores `.frame(maxWidth:)`](references/toolbar-item-ignores-max-width.md) — only a definite width proposes downward
- [WindowFloor resizes the window](references/window-floor-resizes-the-window.md) — `apply` can `setFrame`; per-frame publishes chase the drag
- [SF Symbols need a shared width slot](references/sf-symbol-widths-need-a-slot.md) — no common intrinsic width; one measured slot per icon column
- [Throwaway GUI probe cleanup](references/throwaway-gui-probe-cleanup.md) — capture the PID, kill it in a trap, confirm with pgrep
