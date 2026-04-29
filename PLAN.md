# SolarSpire Project Plan

## 1) What We Are Building

**Game Name:** SolarSpire  
**Genre:** Obby / Skill-based tower climbing  
**Inspiration:** "Tower of Hell" style gameplay  
**Important Rule:** We will make an original game (our own name, art direction, UI style, level pieces, and systems), not a direct copy.

In simple terms: players spawn at the bottom of a tower, climb through hard obstacle stages, and try to reach the top before time runs out.

---

## 2) Main Goal for This Project

Build a playable and fun first version of SolarSpire that has:

1. Randomly generated tower rounds.
2. A round timer.
3. Clear win condition (reach the top).
4. Round reset and new tower generation.
5. Basic progression (wins/points).

---

## 3) Tools We Are Using (and Why)

We are using a **hybrid workflow** because no single tool does everything perfectly.

### A) Codex

**What it is:** AI coding partner.

**Why we use it:**
1. Quickly writes and edits Luau scripts.
2. Helps debug and refactor code.
3. Keeps momentum while building features.

### B) Roblox Studio

**What it is:** The official Roblox game editor and runtime.

**Why we use it:**
1. Needed to build/test/publish Roblox experiences.
2. Lets us run real playtests.
3. Has built-in tools for Explorer, properties, assets, and publishing.

### C) Script Sync (Roblox Studio Beta Feature)

**What it is:** Built-in sync between Studio scripts and local files.

**Why we use it:**
1. Lets Codex edit files on disk while Studio updates scripts.
2. Keeps code in normal folders for version control.
3. Easiest and safest first sync method for this project.

### D) Roblox Studio MCP (`robloxstudio-mcp`)

**What it is:** Bridge that allows AI tools to inspect and modify a live Studio session.

**Why we use it:**
1. Gives Codex richer visibility into live game structure.
2. Speeds up repetitive data model/script operations.
3. Useful for inspection and assisted automation beyond plain file edits.

**Reality check:** MCP is powerful, but not magic. We still do manual playtesting in Studio to confirm gameplay quality.

### E) Git

**What it is:** Version control system.

**Why we use it:**
1. Gives save points (commits).
2. Makes it easy to undo mistakes.
3. Tracks project history as SolarSpire grows.

---

## 4) Project Folder Layout

Root folder:

`/Users/george/Documents/gblox`

Structure:

- `src/server` - server-side gameplay systems (round logic, generation, rewards).
- `src/client` - client-side UI and effects.
- `src/shared` - shared config/modules used by both server and client.
- `assets/segments` - obstacle segment definitions/prefabs and related data.
- `docs` - setup and project documentation.

---

## 5) Setup Status (Already Done)

Completed:

1. Created project folder.
2. Initialized Git repository.
3. Set branch to `main`.
4. Created base folder structure.
5. Added starter docs and `.gitignore`.
6. Installed Roblox Studio MCP plugin.
7. Registered MCP server in Codex.

Still required in Studio (manual clicks):

1. Enable Script Sync feature (if not already enabled).
2. Map Studio folders to local `src/server`, `src/client`, `src/shared`.
3. Enable `Allow HTTP Requests` in Game Settings > Security.
4. Confirm MCP plugin connection state is healthy.

---

## 6) Development Rules

These rules keep the project stable and beginner-friendly:

1. Make small changes, then test immediately.
2. One feature at a time (avoid huge untested changes).
3. Commit often with clear messages.
4. Keep shared constants in `src/shared` (not hard-coded everywhere).
5. If behavior changes, update docs.
6. Prefer clarity over clever code.

---

## 7) SolarSpire Feature Roadmap

## Phase 1: Core Playable (First Milestone)

1. RoundController system.
2. SegmentLibrary with starter obstacles.
3. TowerGenerator that stacks random segments.
4. Round timer and automatic regeneration.
5. Goal detection at tower top.
6. Win reward (basic points/wins).

**Definition of done for Phase 1:**
A player can join, climb a generated tower, win if they reach the top before timer ends, and then a new round starts.

## Phase 2: Game Feel and Stability

1. Kill/reset hazards.
2. Difficulty pools (easy/medium/hard segments).
3. Better UI (timer, altitude/progress, wins).
4. Round transitions and messaging.
5. Basic anti-frustration tuning (spawn safety, clear paths).

## Phase 3: Retention and Polish

1. Coins/economy basics.
2. Small cosmetic shop (e.g., trails).
3. Global leaderboard for wins.
4. Better visual theme for SolarSpire identity.
5. Sound/music pass and final balancing.

---

## 8) Testing Strategy

For each feature:

1. **Expected behavior:** write what should happen.
2. **Build:** implement the smallest version first.
3. **Playtest in Studio:** verify with real character movement.
4. **Fix:** resolve bugs immediately.
5. **Commit:** save working state.

Test focus areas:

1. Tower generation always produces climbable routes.
2. Timer transitions are consistent and not exploitable.
3. Win detection fires exactly once per player per round.
4. Respawn logic does not break round state.

---

## 9) Risks and How We Handle Them

1. **Sync conflicts (disk vs Studio):**
   - Handle with Script Sync conflict prompts carefully.
   - Keep commits frequent.

2. **MCP connection issues:**
   - Restart Studio and Codex MCP server if needed.
   - Continue using Script Sync workflow even if MCP is temporarily down.

3. **Over-scoping too early:**
   - Stick to phase goals.
   - Delay polish systems until core loop is solid.

---

## 10) First Build Sequence (Next Actions)

1. Confirm Script Sync mappings in Studio.
2. Add initial shared config module.
3. Implement RoundController.
4. Implement basic SegmentLibrary and TowerGenerator.
5. Add top goal trigger and win handling.
6. Run end-to-end playtest.
7. Commit Phase 1 baseline.

---

## 11) Success Criteria for v0.1

SolarSpire v0.1 is successful when:

1. New players understand objective in under 10 seconds.
2. Each round creates a fresh tower.
3. Timer, win, and reset loop runs without manual fixes.
4. No major blockers in a 10-minute continuous playtest.

---

## 12) Short Version (for a 14-year-old)

We are making a hard climbing game called SolarSpire.

- Codex writes code in files.
- Roblox Studio runs the game.
- Script Sync keeps code and Studio connected.
- MCP helps AI look inside Studio and do smart actions.
- Git is our save system so we can undo mistakes.

We build small parts, test a lot, and keep improving round by round.

---

## 13) Reproducible Setup Guide (Exact Steps + URLs)

This section explains exactly how this environment was set up so it can be reused for any Roblox project.

## A) Create a project folder

Command used:

```bash
mkdir -p ~/Documents/gblox
```

For a different game, change `gblox` to your folder name.

## B) Initialize Git

Commands used:

```bash
git init /Users/<your-user>/Documents/gblox
cd /Users/<your-user>/Documents/gblox
git branch -m main
```

Why: this creates local version control and sets branch naming to `main`.

## C) Create base folder structure

Command pattern used:

```bash
mkdir -p /Users/<your-user>/Documents/gblox/{src/server,src/client,src/shared,assets/segments,docs}
```

## D) Install Roblox Studio MCP plugin

Project URL:

- https://github.com/boshyxd/robloxstudio-mcp

Command used:

```bash
npx -y robloxstudio-mcp@latest --install-plugin
```

What it did in this setup:

- Installed plugin file to: `/Users/george/Documents/Roblox/Plugins/MCPPlugin.rbxmx`

## E) Register MCP server in Codex

Command used:

```bash
codex mcp add robloxstudio -- npx -y robloxstudio-mcp@latest
```

Why: this lets Codex launch/connect to the MCP server when using Roblox Studio tools.

## F) Configure Roblox Studio for MCP + Sync

In Studio, manual steps:

1. Open your place.
2. Go to `Home > Game Settings > Security`.
3. Turn on `Allow HTTP Requests`.
4. Confirm MCP plugin shows connected.
5. Enable `File > Beta Features > Script Sync`.
6. Map Studio folders to local directories (`src/server`, `src/client`, `src/shared`).

## G) Script Sync Documentation URL

Official docs:

- https://create.roblox.com/docs/scripting/sync

## H) Roblox Studio CLI Documentation URL

Official docs:

- https://create.roblox.com/docs/studio/command-line-interface

## I) Why this setup is reusable for other Roblox projects

To reuse for another project:

1. Make a new folder in `~/Documents/<new-project>`.
2. Run the same Git + MCP commands with that folder.
3. Repeat Script Sync mapping in Studio for the new paths.

This gives you the same Codex + Studio + Sync + MCP workflow with a clean project.
