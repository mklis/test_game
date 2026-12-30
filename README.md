# Test_game

An indie game project for AI-assisted development with Godot 4.8 stable, GDScript and the Compatibility renderer. The design is open. The only scene is an empty Node named Main.

## Launch

1. Open Godot 4.8 standard edition. No plugins or export templates are required to play locally.
2. In Project Manager, choose **Import** and select [game/project.godot](game/project.godot). Open it and let the first import finish.
3. Press **F5** to run. Expect a blank window after the splash screen. Press **F8** to stop.

From the repository root, if Godot is on PATH, use `godot --editor --path game` for the editor or `godot --path game` to run directly. In PowerShell you can replace `godot` with `& "C:\path\to\Godot.exe"`.

## Startup check

Run from the repository root on a fresh checkout and after scene or resource changes.

```sh
godot --headless --path game --import
godot --headless --path game --verbose --quit-after 3
```

Both commands should exit with code 0 and no errors. Look for a completed load of `res://main/main.tscn` in the second log. This checks startup only. Use F5 to check rendering.

## Working in this repo

- [game/](game/) is the Godot resource root (`res://`). [main.tscn](game/main/main.tscn) is the entry point.
- [AGENTS.md](AGENTS.md) covers architecture, AI collaboration and testing.
- [Roadmap](docs/roadmap.md) tracks milestones. Copy the [game brief](docs/templates/game-brief.md) and [feature spec](docs/templates/feature.md) into docs as decisions are made.
- Keep exports in build/ or exports/ at the repository root. Commit source assets and their .import and .uid sidecars. Godot regenerates game/.godot/ locally.
