# DECISIONS

Decisions Yogurt made for this project, newest first. Times are UTC.

## 2026-12-19
- Workbook README (Yogurt, 17:31 UTC, "Yes" to fixing the stale lines): workbook/README.md updated (6.3 answered strict, Security Helmet confirmed, Bag image redrawn, 7.6 and 7.7 closed, BN30 flags noted in 7.4, loose PNG list and 1400 px layout corrected). The xlsx was not touched. Report: workbook-recheck/recheck-2026-12-19.md.
- Fonts on snapshots and other pages (Yogurt, 17:24 UTC, tapped "Do everything in the plan"): DM Sans plus Instrument Sans inline on 11 private snapshots and on Quiz compiler, Miyabers, Cipher Workbench and Pre-Raid (C), done 17:25 to 17:26 UTC (Token Cost Guess snapshot skipped, it uses no web font; STK untouched). Refreshing the 3 public snapshots (Kit Optimizer, Price Refresh, Pre-Raid) from today's live pages: built and tested, publish waits for Yogurt's go. The Home Hub snapshot was rebuilt by the security thread at 17:23 UTC instead (only the 3 public tiles). Plan: security-review/plan-snapshot-fonts-2026-12-19.md.
- Skill audit (Yogurt, 16:53 UTC, "Send cards", all 5 saved): arena-breakout-mobile-slop trimmed to shared rules, abm-tool-data-write, abm-workbook-tier-lists, rebirth, living-roadmap fixed. Report: skill-audit/AUDIT-2026-12-19.md.
- Security fixes (Yogurt, 17:01 to 17:07 UTC, "Approve"): M1 Price Refresh db rules admin read and write; M2 Event Tracker and Weekly Recap db read admin; M3 fonts inline, DM Sans body plus Instrument Sans headings on 15 live pages and 3 public snapshots (OFL notices kept). L5 CSP meta on 15 live pages (Yogurt, 17:16 UTC). L6: private visitor Home Hub snapshot with only the 3 public tiles (Yogurt, 17:22 UTC). Details: security-review/FINDINGS.md.
- Home Hub STK tile (Yogurt, 17:03 to 17:09 UTC): link-only wide tile in Plan, badge "Made by Claude Duet", lede fifteen, Version 11; local.html and the public snapshot left alone; Claude Duet's heads-up posted in the project chat (Duet can't be messaged).
- Kit Optimizer: headset and mask are not optional on a helmet that has the slot; separate Skip switches for owning no headset or mask (Yogurt, 17:00 UTC).
- Phone QA: re-measure live pages, then patch all small tap targets (Yogurt, 09:44 and 16:49 UTC); 9 pages got style qa-tap2.
- Memory audit approved (Yogurt, 02:29 UTC): MEMORY.md is an index; detail moved to topic files and skills.

## 2026-12-11
- New artifacts use JS for everything and C only for math (Yogurt, 08:42 UTC; "heavy" was dropped from the rule at 08:43). Swift is still not used.
- Yogurt chose "also all live pages" for moving math into C (08:44 UTC). Result: only pages with real math got it (Death Log fitting maths, Pre-Raid counting, small helpers in Raid Tracker, Map Notes, Death Log). Other pages stayed JS; the kit solver (about 2 ms) is the open candidate.
- Both Swift test artifacts were deleted at Yogurt's request; a private C Pre-Raid Checklist copy remains (slug cc1243fd-4fb3-4443-96d3-b94434da3d35).
- The wasm-in-artifacts skill was saved, and sharper descriptions were saved for cli-shell-work, abm-tool-data-write and abm-workbook-tier-lists. The other 15 personal skills are not done yet (the card tool shows 3 at a time).

## 2026-12-10
- Swift (WebAssembly) is not used for now. Benchmarks: Swift, C and Rust were about 9.7x faster than JS on heavy math, but equal or slightly slower on light page work, and the Kit Optimizer solver takes about 2 ms in JS. Revisit only for a genuinely heavy tool (for example a gear upgrade-path planner). Test files: /mnt/project-files/swift-wasm-test/.
- "Fix all bugs" approved fixing every item from the phone QA sweep. Four were fixed (tap targets on Pre-Raid, Home Hub, Field Guide, Ammo Chart); three were not real bugs.
- /birth is a personal skill (saved to Yogurt's account, works in every project). It writes handoff notes to /mnt/project-files/handoff/ and gives every file one owner so parallel crews stay in sync. Yogurt chose to keep it as a personal skill.
- Cache and idle settings live in /mnt/project-files/settings.json (promptCacheTtl 1h, subagentPromptCacheTtl 1h, idleCompaction false). It is only a file; nothing reads it yet.
- Margin Evals install and run: dropped for the cloud. Do it on Yogurt's own computer (reminder set for 2026-12-11 08:51 UTC).
- Push rights are not needed to download a public repo or release; they are only needed to add a repo to the project.
- Do not bypass the sandbox GitHub gate.

## 2026-12-09
- Reply length is 5 to 80 words, two-sentence paragraphs. The 380 word minimum is dropped.
- Compute log: add a row whenever Yogurt sends a meter number.

## 2026-12-08
- Keep the paused Weekly recap and Home hub refresh tasks, the Weekly Recap and Home Hub pages, and the older local Kit Optimizer copy.
- Price Refresh uses stock colors (green up, red down).
- Keep the Cost page tile on the public Home Hub.
- Set private db rules right before the first real data import, not before.
- New tools, data rewrites and live-page overwrites start with "Inspect the live page and its files. Make a plan. Stop and wait for approval." Small edits skip it.
- All scheduled tasks live in the thread "Move scheduled tasks to one thread".
- Both acks on every new thread are written in Yogurt's style.

## Earlier
- Hard compute cap is 100%; usage resets Sunday 4 PM UTC+8.
- Do not create or edit Claude Docs docs until Yogurt says otherwise.
- Overlapping threads: suggest merging them under one owner.
- Plan first for new builds, one small testable feature per thread.

## 2026-12-14
- Yogurt: KEEP the small C helper swaps (Raid Tracker percent, Map Notes clamp, Death Log clamp and Cholesky, Pre-Raid counting) and the C kit solver on Kit Optimizer and Field Guide~ No revert~
