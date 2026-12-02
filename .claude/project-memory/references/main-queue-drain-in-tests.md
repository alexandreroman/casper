---
name: "Waiting on a main-queue hop in a test"
description: "Drain the main queue up to a sentinel block; a short RunLoop.run(until:) slice can service nothing on a loaded CI runner"
type: reference
---

# Waiting on a main-queue hop in a test

Work AppKit or app code defers with `DispatchQueue.main.async` or
`OperationQueue.main` — `LinkCursorTextView`'s reported height, AppKit's
TextKit 2 → 1 migration (see [[textkit1-fallback-on-nstexttable]]) — runs on
a later main-queue drain. **A test reaches it by draining up to a sentinel**:
enqueue `DispatchQueue.main.async { done = true }` and run
`RunLoop.current.run(mode: .default, before: deadline)` until `done`. The main
queue is FIFO, so everything queued before the sentinel has run by then,
however slow the machine; the deadline is only a hang guard.

**A time slice is not a hop.** `RunLoop.current.run(until: Date() + 0.01)`
services nothing when the thread reaches it after its own deadline — measured
by sleeping 15 ms between computing the date and running the loop. A loaded
GitHub runner does exactly that, so a test resting on a 10 ms slice passes on
every development Mac and flakes on CI.

**Reproducing CI starvation locally**: run the bundle directly under
background QoS, alongside two `(while :; do :; done) &` busy loops per core
(killed in a trap, as in [[throwaway-gui-probe-cleanup]]). Busy loops alone,
at default QoS, do not reproduce the slice flake.

```bash
taskpolicy -b xcrun xctest -XCTest CasperUITests.<Suite> \
  .build/out/Products/Debug/CasperUITests.xctest
```

`WorkspaceInfoPanelTests.settleLayout` is the worked example.
