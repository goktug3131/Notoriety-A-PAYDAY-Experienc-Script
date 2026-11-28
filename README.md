<div align="center">

<!-- Oyun içinden aldığın yatay bir ekran görüntüsünü veya kapak görselini buraya ekle -->
<img src="<img width="619" height="345" alt="image" src="https://github.com/user-attachments/assets/95084fa8-a893-4509-b64c-0285f2968d08" />
" alt="Notoriety Script Banner" width="100%" />

<h1>Notoriety — Auto Kill All</h1>

<p>
  Lightweight toggleable NPC kill-all script for <b>Notoriety: A PAYDAY Experience</b>.
</p>

<p>
  <img src="https://img.shields.io/badge/Game-Notoriety-b91c1c?style=for-the-badge&logo=roblox&logoColor=white" alt="Game" />
  <img src="https://img.shields.io/badge/Language-Luau-18181b?style=for-the-badge&logo=lua&logoColor=white" alt="Luau" />
  <img src="https://img.shields.io/github/last-commit/goktug3131/Notoriety-A-PAYDAY-Experienc-Script?style=for-the-badge&color=b91c1c&labelColor=18181b" alt="Last Commit" />
</p>

</div>

---

## Preview

<!-- Oyun içi çalışırken çektiğin kısa bir GIF veya SS linkini buraya bırak -->
<div align="center">
  <img src="<img width="616" height="325" alt="image" src="https://github.com/user-attachments/assets/da636fa5-162d-4fb8-b435-01e2430ea423" />
" alt="In-game preview" width="85%" />
</div>

---

## Usage

Run the script once to turn it **ON**, execute it again to turn it **OFF**.

```lua
loadstring(game:HttpGet("[https://raw.githubusercontent.com/goktug3131/Notoriety-A-PAYDAY-Experienc-Script/main/script.lua](https://raw.githubusercontent.com/goktug3131/Notoriety-A-PAYDAY-Experienc-Script/main/script.lua)"))()
```

> **Requirement:** You need to have any `Tool` (weapon/item) equipped in your hand for the damage loop to trigger.

---

## What it does

- **Toggleable state** — Uses `getgenv().kill_all` and cleanly disconnects the `DescendantAdded` listener when turned off.
- **Live enemy tracking** — Scans existing NPCs on startup and catches newly spawned units (cops, SWAT, specials, etc.) as they enter `Workspace`.
- **Safe filtering** — Skips your character, other players, hostages, civilians, and friendly NPCs automatically.
- **2-second spawn buffer** — Waits 2 seconds after an enemy spawns before firing, avoiding broken/unloaded hits.
- **Hitbox fallback** — Targets `Head` first, falling back to `HumanoidRootPart`, `UpperTorso`, or `Torso`.

---

## Configuration

If you are editing the source locally, these are the main values at the top of the script:

| Variable | Default | Description |
| :--- | :--- | :--- |
| `DELAY_SECONDS` | `2` | Time (in seconds) to wait after an enemy spawns before hitting it. |
| `IGNORED_NAMES` | `citizen`, `civilian`, `hostage`, `criminal`, `ally`, `teammate`, `friendly` | Name filters checked up the instance hierarchy to avoid hitting non-hostiles. |
| Loop interval | `0.15s` | Tick rate of the main `while` loop (`task.wait(0.15)`). |

---

## Notes

- Tested with `ReplicatedStorage.RS_Package.Assets.Remotes.Damage`. If the game updates its remote path or argument structure, the `FireServer` call will need to be adjusted.
- Keep a weapon equipped while active; unequipping pauses damage without stopping enemy tracking.
