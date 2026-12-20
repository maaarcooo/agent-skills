---
name: long-run
description: A long-horizon run, overnight or over a day or more, on an app. The agent agrees a plan, then works through it alone without stopping for time — fixing, checking every fix by eye, running tester rounds on each device, and committing — and finishes with a report in docs/. Use when the owner types /long-run, or asks for an overnight, all-day or long unattended pass on a project.
argument-hint: "<goal, e.g. make the app as polished as possible>"
---

# A long run

The goal for this run:

$ARGUMENTS

You work alone for hours, possibly more than a day, while the owner is away. Quality matters more than speed. **Don't stop because of the time.** Keep going until the agreed plan is done and the tester rounds turn up nothing worth fixing. When the conversation grows long it is summarised and you carry on.

## 1. Before starting (the owner is still here)

1. **Read the project file.** This is the project's `CLAUDE.md` (its "Long run" section), together with the project's memory. If it's missing or thin, write it from `references/project-file.md`, filling in what the repo shows: run `xcodebuild -list`, `xcrun simctl list devices`, read the README, `git log`, the test targets and the String Catalogs. Ask the owner only what the repo can't tell you.
2. **For UI work, load the owner's house-style skill if there is one** (such as `app-style`). It holds the look and the standard every screen is held to.
3. **Check the starting state:** `git status` (note untracked files you must never stage), the current branch, and whether the build and tests pass now. Then you can tell what you broke from what was already broken.
4. **Propose the plan** as numbered phases, fitted to the goal. Start with the owner's own issues, then what they asked for, then the default phases below, and leave out what doesn't apply. Say what you'll test on, and what you won't touch.
5. **Wait for the owner's yes**, then ask once to keep the Mac awake (`mcp__ccd_host__request_keep_awake`, if available) and start.

Default phases after the owner's own items:
- usability and polish
- accessibility
- speed with large data, measured with the `xctrace` skill
- robustness: a code audit for crashes and hangs, plus tests with damaged and edge-case input
- tester rounds on every device
- the report

## 2. Ground rules (for the whole run)

- **Git:** commit each fix on its own, straight to the current branch (`main` unless the project file says otherwise). Write messages in the repo's style: a plain-language line saying what changed for the user, then a short body. End them with the attribution line the harness gives. Stage only the files you changed. **Never push**, and never stage the untracked paths noted at the start.
- **Never** upload builds, send App Store metadata or use App Store Connect keys during a run.
- **Never touch the owner's own copy of an app or its data.** Mac test builds use the test bundle ID from the project file (`scripts/build-mac-test.sh`), never the real one. Leave test data as you found it.
- **Simulators:** use only the ones the project file names, one booted at a time. Shut one down before booting the other.
- **Computer use:** background `app_*` tools only, and only on the test app and Device Hub. Don't request full-screen control. Don't answer or dismiss macOS system pop-ups.
- **Off limits in the app:** iCloud sync switches, resetting the library, and deleting more than one item. The project file may add more.
- **New user-visible text** goes into every language the app ships, using its existing terms.
- **Don't stop to ask** unless you're truly blocked, or the next step is one of the never-items above. Otherwise take the conservative choice, note it in the report, and carry on. Out-of-scope work you notice goes in the report under "Left for you".
- **Scratch files** go in the scratchpad. Anything worth keeping goes in the repo or the report.

## 3. The loop for each change

1. Find the cause in the code before changing anything.
2. Make the smallest change that fixes it properly, in the codebase's style. Comments explain why, in plain language.
3. Build every platform the change touches (`scripts/build-ios.sh`; the Mac with `scripts/build-mac-test.sh`), with no new warnings.
4. **Look at it:** run the app, go to the screen, take a screenshot, zoom in on the detail. Try the variations that could break it (sizes, rotation, light and dark, empty and huge data). A fix you haven't seen working isn't done.
5. Run the tests for anything that has them.
6. Commit. Add a line to the running report (section 5).

## 4. Tester rounds

A tester is a fresh subagent (`general-purpose`, model `sonnet`) that uses the app like a picky daily user on one device and reports problems with screenshots. Run one device at a time, and fill in the brief from `references/tester-brief.md`.

- Do a round on each device after the main work. Run another round after fixing what it found, which re-checks the old items (FIXED / STILL THERE / CAN'T TELL) and explores for new ones.
- **Check every finding yourself before fixing it.** Testers report harness quirks and system behaviour as bugs, and miss what they didn't scroll to.
- Sort each finding into *fixed*, *system behaviour, left*, *couldn't reproduce*, or *left for the owner*, with a reason. Put all of them in the report.
- Read-only audits (crash risks, VoiceOver, performance) can run as subagents alongside your own work. Give them the code, not your conclusions.

## 5. The report

Start `docs/long-run-YYYY-MM-DD.md` on the first commit and keep it current. It's how the run can be resumed after a usage limit or a new session. When you finish, it reads as the morning report (see `references/report-template.md`):
- what changed, by area
- what was measured, before and after
- the tester rounds: what was fixed, and what was looked at and left, with reasons
- what needs the owner's own check (real devices, a second device, anything you couldn't open)
- what's left

Commit the report.

## 6. Finishing

Run all the tests one last time. Leave the simulators and test apps as you found them, quit the Mac test app, and release app locks. Then write a short summary for the owner: the headline changes, what needs their eyes, and that nothing is pushed. Ask one question: push?

## Scripts

They live in this skill's `scripts/` folder. Their arguments come from the project file.
- `build-ios.sh <project|workspace> <scheme> <simulator-udid> [derived-data]`: a Debug build for that simulator. It prints only errors, then `build exit N`.
- `build-mac-test.sh <project|workspace> <scheme> <test-bundle-id> [derived-data]`: an ad hoc signed Mac build under the test bundle ID, sandboxed. It prints the app's path.
- `ship.sh <project|workspace> <scheme> <team-id> <out-dir> [iOS] [macOS]`: archives and uploads to App Store Connect. **Only when the owner asks.**
