# Test_game

Star Garden is a one-screen exploration prototype built with Godot 4.8 stable, GDScript and the Compatibility renderer.

## Launch

1. Open Godot 4.8 standard edition. No plugins or export templates are required to play locally.
2. In Project Manager, choose **Import** and select [game/project.godot](game/project.godot). Open it and let the first import finish.
3. Press **F5** to run. Move with **WASD** or **arrow keys**. Touch all three stars to win. Press **R** to restart at any time or **F8** to stop.

Hold **Shift** while moving to sprint. The clock starts when the scene starts, freezes on the third pickup and resets with **R**. The victory panel shows minutes, seconds and hundredths.

Open main/main.tscn and select Player to edit **Speed** (pixels per second) and **Sprint Speed Multiplier** (default 1.6) in the Inspector.

From the repository root, if Godot is on PATH, use `godot --editor --path game` for the editor or `godot --path game` to run directly. In PowerShell you can replace `godot` with `& "C:\path\to\Godot.exe"`.

Avoid the horned minotaur patrolling the middle passage. Touching it ends the run. Press **R** to try again. The bottom-right version comes from **Project Settings → Application → Config → Version**.

## Startup check

Run from the repository root on a fresh checkout and after scene or resource changes.

```sh
godot --headless --path game --import
godot --headless --path game --verbose --quit-after 3
```

Both commands should exit with code 0 and no errors. Look for a completed load of `res://main/main.tscn` in the second log. This checks startup only. Use F5 to check rendering.

## Windows release builds

[Windows release build](.github/workflows/windows.yml) runs on a GitHub-hosted Windows runner. It checks SHA-256 hashes for the official editor and export templates, verifies Godot `4.8.stable.official.6b1d9928d`, imports the project, starts the main scene headlessly and runs the prototype test at 60 FPS. It then exports the existing **Windows Desktop** x86_64 release preset and checks for a nonempty executable and PCK.

- Pull requests targeting `main` run all checks and export without uploading.
- Every push to `main`, including a merge, uploads a successful build for seven days.
- Once the workflow is on `main`, choose **Actions → Windows release build → Run workflow**, select a branch and run it to build on demand.

Open the successful main or manual run and download **Star-Garden-Windows-x86_64-<run number>** under **Artifacts**. Extract the entire ZIP and run `Test_game.exe` on 64-bit Windows. Keep `Test_game.pck` beside it. Signed-in users with repository read access can download artifacts, including on public repositories. This workflow creates no GitHub Release or external deployment.

To reproduce the export in PowerShell, install the matching 4.8 stable templates through Godot's **Editor → Manage Export Templates**, run the startup and prototype checks, then run these commands from the repository root with Godot on PATH.

```powershell
New-Item -ItemType Directory -Force build/windows | Out-Null
godot --headless --path game --export-release "Windows Desktop" "$PWD/build/windows/Test_game.exe"
```

## Publish a Windows alpha to itch.io

Only run [Publish to itch.io](.github/workflows/publish-itch.yml) after release approval. A successful run updates the live `windows-alpha` channel. Merging, pushing and running **Windows release build** alone never publish to itch.io.

1. In **Settings → Secrets and variables → Actions**, keep the Butler API key in the repository secret `BUTLER_API_KEY`. Set the repository variable `ITCH_TARGET` to `account/project-slug` without a URL or channel. Never enter credentials in workflow inputs.
2. Select **Actions → Publish to itch.io → Run workflow**. Choose **main**, enter a version such as `0.1.0` or `0.1.0-alpha.1`, and select **Run workflow**. Other refs fail before the build.
3. Wait for the shared Windows build to validate, test, export and smoke-test the selected commit. The publishing job downloads that run's artifact, checks the EXE and PCK, installs [official Butler](https://itch.io/docs/butler/installing.html) and [pushes the folder](https://itch.io/docs/butler/pushing.html) with the entered version.
4. Check the version and channel in the itch.io project dashboard after processing. If the upload reports an error, check the dashboard before retrying to avoid a duplicate upload.

## Working in this repo

Run `godot --headless --path game --fixed-fps 60 --script res://tests/prototype.gd` to check movement, sprint, collisions, collection, timing, victory, minotaur contact and restart. For a graphical run, omit `--headless` and append `-- --screenshots` to capture start.png, win.png and loss.png in game/.godot/.

- [game/](game/) is the Godot resource root (`res://`). [main.tscn](game/main/main.tscn) is the entry point.
- [AGENTS.md](AGENTS.md) covers architecture, AI collaboration and testing.
- [Roadmap](docs/roadmap.md) tracks milestones. Copy the [game brief](docs/templates/game-brief.md) and [feature spec](docs/templates/feature.md) into docs as decisions are made.
- Keep exports in build/ or exports/ at the repository root. Commit source assets and their .import and .uid sidecars. Godot regenerates game/.godot/ locally.
