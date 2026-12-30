# Contributor and AI agent guide

Read README.md, docs/roadmap.md and the relevant design notes before editing. Check Git status and preserve unrelated work. Work inside game/ for Godot content.

## Scope

- Keep the blank startup scene until a gameplay task is explicitly requested. Templates and roadmap ideas are proposals.
- For each task, identify the smallest observable outcome. Flag unresolved design choices and record agreed decisions in docs/.
- Keep changes focused. Avoid new dependencies, engine upgrades and broad refactors unless the task calls for them.

## Godot conventions

- Use Godot 4.8 and typed GDScript where practical. Use tabs, snake_case for files, functions and variables, PascalCase for classes and nodes, and UPPER_SNAKE_CASE for constants.
- Let Main compose scenes. Put each feature's scenes, scripts and local resources together under res://features/<name>/ when needed. Extract shared resources only after reuse.
- Keep state with its owner. Call child methods directly and use signals to report events to parents. Prefer local references over absolute scene paths. Reserve autoloads for genuinely persistent state.
- Move resources through the editor to preserve references. Keep generated caches, credentials and builds out of Git.

## Verification

Run the README startup check after project changes. Inspect errors even on a zero exit code. For visible changes, run F5 and check the feature spec's expected results. Include a failure or boundary case.

For repeatable logic checks, add small deterministic SceneTree scripts under game/tests/ as needed. Run with `godot --headless --path game --script res://tests/<name>.gd`. Report failures with push_error and quit(1), and finish successful runs with quit(0). No test framework is installed.

Review the diff and untracked files. Report changed behavior, checks run, results and any unverified assumptions.
