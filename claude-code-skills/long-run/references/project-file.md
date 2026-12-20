# The project file

Every project a long run works on keeps the facts that differ between apps in a "Long run" section of its own `CLAUDE.md`, at the repository's root. Fill in what the repo shows, ask the owner the rest, and commit it. Keep it to facts: the method is in the `long-run` skill, and the look is in `app-style`.

```markdown
## Long run

The `long-run` skill reads this. For UI, follow the `app-style` skill.

- **Build:** project `App.xcodeproj` (or workspace), scheme `App`. The Mac test bundle ID is `com.example.app.test`, never the real `com.example.app`.
- **Simulators, one at a time:** "iPhone 17 Pro" (UDID …), "iPad Pro 11-inch (M5)" (UDID …).
- **Run on a simulator:** `xcrun simctl install <udid> build/dev/Build/Products/Debug-iphonesimulator/App.app && xcrun simctl launch --terminate-running-process <udid> com.example.app`
- **Tests:** `cd Package && swift test` (N pass), plus any app test plans.
- **Test data:** what's on the simulators and the Mac test build (for example "about 500 songs, made-up albums; variants such as (Live) are test data"), and how to restore it.
- **Off limits:** anything beyond the skill's list (sync switches, account screens, payment, deleting more than one item).
- **Languages:** the String Catalog(s) and the language list. New text goes into all of them.
- **Branch:** `main`, committed directly (or the project's own branch rule).
- **Never stage:** untracked folders that must stay out of commits.
- **Release (only when the owner asks):** where the version lives, `ship.sh` arguments (team ID), the release notes files, and the metadata script with the Python that has its dependencies.
- **Waiting on others:** features not to start (for example "CarPlay waits on Apple's entitlement").
```
