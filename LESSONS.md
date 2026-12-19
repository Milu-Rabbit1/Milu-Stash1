# LESSONS

Things learned the hard way in this project. Newest first.

## 2026-12-19
- Public snapshot recipe (old builders in /home/user/abm-rollout are gone): from the live page drop the Live/Local bar and its script, add the notice block, add the read-only window.__abmSnap shim with frozen db docs (Kit: fits, legfits, sheet; never prefs, those are personal settings), replace window.claude with it, swap live artifact links for snapshot links, scrub the owner's name. Kit as a viewer forces where=db, so two lines are patched to keep settings on the device. Script: security-review/font-tools/rebuild.py, tests kit-test.js and check.js.
- Check list_artifacts versions right before planning a rebuild: the security thread rebuilt the Home Hub snapshot while this plan was being written.
- Token Cost Guess pages use a system font stack, no web font to swap. A page published with a missing artifact-thumbnail file only warns (Ammo snapshot already had that link).
- Workbook recheck: the old 1400 px tier images (T3 to T6 Helmet, T2 to T6 Mask, T1 to T4 Body Armor) re-render pixel for pixel with render_tier_list changed to 400 px columns, 26 px names and 24 px values drawn 27 px below the name. Compare only below the title bar (y from 90) and try star variants (none, S, S and A). 21 of 27 workbook images are displayed stretched because Yogurt resized them; README says leave them.
- The Kit Optimizer db holds live data the workbook lacks: `sheet/base` (rolled prices; all 55 items differ from the workbook), `legfits` (BN30 flags on 11 body armors, not empty) and `fits` (9 docs). Get the db slug with get_artifact on the artifact link; db_get with as_file saves the doc under /tmp/claude-tool-results.
- python3 -I ignores the script's own folder: add sys.path.insert(0, folder) before importing sibling scripts.
- propose_skills improvements are refused until the skill's current SKILL.md has been printed in the conversation (cat it first).
- A meta CSP in the page head is enforced in the viewer on top of the platform header (negative test blocked an outside fetch); test CSP with the artifact emulator, not by guessing. edit_version with an anchored edit on <head><meta charset=utf8> is the safe way to add head tags without clobbering other threads.
- Pages have index.html and local.html (Loadout Roulette: live.html and local.html); patch every html file, not just index. Other threads edit Kit Optimizer and Home Hub live, so read_file again right before publish_files (409 means redo on the new content). publish_files cannot read /tmp, copy to /home/user first.
- Inline font trick: one variable woff2 with @font-face font-stretch 85% 85% gives a condensed look for headings without a second file.
- A link to an owner-only artifact (STK, Token Cost Guess) is a dead link for visitors; check get_artifact link_fails_for before adding one to a shared or snapshot page.
- harness/run.js overwrites REPORT.md and last-run.json even for one page: run it from a /tmp copy of harness/ and copy back only live/<page>.html.
- Parallel memory_str_replace calls on one file both applied but one token came back stale; send edits to one file one after another and read back.
- Kit Optimizer flow.js expected 28 assumed helmets; run it with kit-optimizer/test/run-flow.sh (legacy fixture) after workbook rule changes.
- Local page copies lag live ones: measure live (read_file with paths saves it to disk, harness/live/). Checkboxes inside tall labels are false positives in the tap-target count.
- Count soft cap hours from the real last Sunday 08:00 UTC and name which cap (soft or hard) when quoting room.

## 2026-12-11
- Benchmark only what Yogurt asked for (C vs JS); an extra variant in the run drew a complaint. Use medians of many randomized rounds and report the p25 to p75 range: overlapping ranges mean no winner. A single cold run misleads (Swift looked 2.4x slower).
- Profile before porting to C: Saltline spent under 1% on game logic and 95% drawing the canvas, and the Kit Optimizer solver takes about 2 ms, so C cannot help those. Death Log's Cholesky fit is the one real numeric kernel.
- A decision card tap can land while the plan it asks about is still posting. If a rule says "wait for approval of the plan", confirm once after the plan is visible.
- Embedded Swift: a global Array crashes at runtime; C needs `-fno-builtin` or a loop zeroing memory pulls in memset and the link fails. Use `-ffp-contract=off` to keep results bit-identical to JS.
- Pages can load a small wasm module synchronously (`new WebAssembly.Instance(new WebAssembly.Module(...))`) with a JS fallback in a try/catch, so no startup restructuring is needed.

## 2026-12-10
- Local page files in /mnt/project-files are fragments without the head the platform adds (viewport meta, the [hidden] rule). Wrap them in that head before QA, or you get false bugs.
- Push rights are only needed to add a repo to the project, not to download a public repo or release.
- The sandbox GitHub gate blocks api.github.com for repos that are not attached to the project. An install script that starts with a GitHub API call will fail with a 403 and install nothing.
- Read an install script before running it. Download it to its own folder first instead of piping it into bash.
- A settings file in the project folder is only a file. Nothing reads it unless a real setting points at it, and unconfirmed keys are usually ignored.

## 2026-12-09
- Meter cost is mostly a fixed charge per reply, not per word. Long replies cost about 0.4 session points and short ones about 0.1, so a word minimum wasted compute.
- The meter moves in whole percents, so small tests are rough. Use system "sent at" times, not stamps typed inside a message.

## 2026-12-08
- Message order matters: a handoff note's parts must all come after the handoff note message.
- Threads wrote "7~1" and "37~6%" at first. A "~" never goes inside a number; always scan digit-dot-digit before sending.
- When a thread's first message was plain, the cause was the coordinator's acks missing the preferences. Write start_thread acks in Yogurt's style.

## Earlier
- Workbook prices are a stale snapshot and change in real time; add a cushion on kit targets.
- Dark Zone supply-marked items must be carried into a raid and extracted before resale; they can't go in the secure container.
- Deleting and recreating a scheduled task loses its run history; edit it instead.
- When work overlaps a running thread, suggest merging under one owner.
