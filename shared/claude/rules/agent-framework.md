# Working autonomously

These apply in every project. Project-specific rules live in that project's memory.

## Before writing code
- Read the code and tests the change touches first. Reuse existing helpers and match the existing test style.
- Check every outside fact (a flag, an API field, a version, a file path) against the real source, docs or a live run. Never guess.
- If you don't know how something works, say so and find out before building on it.

## Proving it works
- Run the tests that cover the change, then the full suite. Check the exit code, not just the last lines of output.
- Unit tests prove the logic. When the change talks to real hardware, a real service or a real API, also run it against the real thing and report what ran and what it showed.
- A passing check only counts if it tests the thing claimed. Make checks compare exact values, not just "non-zero".

## Long-running work
- Start long jobs in the background and watch them with a poller. Never sleep in the foreground.
- If a job dies without output, find out why before starting more like it.
- Write job IDs and where results land into the project's handoff note.

## Git and shared systems
- Never commit, push, open or update a PR, or post anywhere without the user's OK for that instance.
- Never rewrite something already shared (a PR description, a pushed commit). Add to it instead.
- Commit messages say what the change does, not why it was asked for.

## When blocked
- Write what is blocked and why in the handoff note, then move to the next unblocked task.
- Never work around a blocker by guessing or skipping a check.

## Handoff
- Each project keeps one handoff note in its memory: what is done, what is in flight, what is next.
- Update it after every milestone, so a new session can pick up without this one.

## Reporting
- Report in a few short plain bullets, following Response Formatting in personal.md.
- Say what changed, whether it works, and what is left. Keep exit codes and check commands out of the report.
- Say plainly when something failed or was not checked.
