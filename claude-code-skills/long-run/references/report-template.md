# The report

`docs/long-run-YYYY-MM-DD.md` (or `docs/overnight-YYYY-MM-DD.md`, as Refrain's are). Keep it current as you go, so the run can resume from it. Plain language, written for the owner reading it in the morning.

```markdown
# Long run, [dates]

What changed, what was measured and checked, and what's left for you. Every change is committed on `main`; nothing is pushed.

## Your issues
- **[Issue in the owner's words].** What it does now, and where.

## [Each phase: the feature, Mac, Accessibility, Speed, Robustness …]
- One bullet per change, saying what the user sees, not the code.

## Speed
| | Before | After |
|---|---|---|
| [what was timed, on what data and build] | … | … |

## Tester rounds
Fixed from their reports:
- **[Area]** [what was wrong and what it does now].

Reported, looked at and left:
- [Item]: [why: system behaviour / couldn't reproduce / the testers' tools].

## Left for you
- What needs a real device, a second device, or your own eyes, and why I couldn't check it.
- What's waiting on someone else.
- Smaller items I chose to leave, with a reason.
```
