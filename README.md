# SolarSpire

SolarSpire is an original, Tower-of-Hell-inspired Roblox obby built with Codex + Roblox Studio.

## What This Repo Is

This repository is the local source of truth for SolarSpire scripts and docs.

- `src/server` contains server gameplay code.
- `src/client` contains client/UI code.
- `src/shared` contains shared modules and config.
- `docs` contains setup and project notes.

## Core Workflow

1. Codex edits files in this repository.
2. Roblox Studio Script Sync mirrors local files into Studio.
3. Playtest in Studio.
4. Commit working changes with Git.

## Setup (Replicable for Any Roblox Project)

This is the exact setup flow we use for Codex + Roblox Studio + Script Sync + MCP.

### 1) Prerequisites

1. Roblox Studio installed and signed in.
2. Codex CLI/App installed.
3. Node.js installed (needed for `npx`).
4. Git installed.

### 2) Create and initialize project folder

```bash
mkdir -p ~/Documents/gblox
git init ~/Documents/gblox
cd ~/Documents/gblox
git branch -m main
mkdir -p src/server src/client src/shared assets/segments docs
```

### 3) Install Roblox Studio MCP plugin

MCP project:

- [boshyxd/robloxstudio-mcp](https://github.com/boshyxd/robloxstudio-mcp)

Install plugin:

```bash
npx -y robloxstudio-mcp@latest --install-plugin
```

Expected plugin output location (macOS):

- `/Users/<your-user>/Documents/Roblox/Plugins/MCPPlugin.rbxmx`

### 4) Register MCP server with Codex

```bash
codex mcp add robloxstudio -- npx -y robloxstudio-mcp@latest
```

### 5) Configure Studio settings

In Roblox Studio:

1. Open your place.
2. Go to `Home > Game Settings > Security`.
3. Enable `Allow HTTP Requests`.
4. Go to `File > Beta Features` and enable `Script Sync`.
5. Restart Studio if prompted.

### 6) Map Script Sync directories

Create/select these folders in Explorer and sync them:

1. `ReplicatedStorage/SolarSpireShared` -> `/Users/<your-user>/Documents/gblox/src/shared`
2. `ServerScriptService/SolarSpire` -> `/Users/<your-user>/Documents/gblox/src/server`
3. `StarterPlayer/StarterPlayerScripts/SolarSpire` -> `/Users/<your-user>/Documents/gblox/src/client` (when client scripts are added)

### 7) Verify it works

1. Press Play in Studio.
2. Confirm server output logs (for example `[SolarSpire] ...`).
3. Confirm generated objects appear in `Workspace`.

## Useful Links

- Script Sync docs: [create.roblox.com/docs/scripting/sync](https://create.roblox.com/docs/scripting/sync)
- Studio CLI docs: [create.roblox.com/docs/studio/command-line-interface](https://create.roblox.com/docs/studio/command-line-interface)
- MCP repo: [github.com/boshyxd/robloxstudio-mcp](https://github.com/boshyxd/robloxstudio-mcp)

## Current Project Phase

We are currently building the first playable loop:

1. Procedural tower generation.
2. Round timer and reset.
3. Goal detection and win rewards.

For full roadmap details, see [PLAN.md](/Users/george/Documents/gblox/PLAN.md).

## SolarSpire First POC (Proof of Concept)

This first POC is a minimal playable version to prove our workflow and core game loop.

### POC Goal

Show that we can:

1. Generate a fresh obby tower each round.
2. Let players climb floor-by-floor to a top goal.
3. Track round time and reset automatically.
4. Reward wins when players reach the goal.

### POC Gameplay Loop

1. Round starts and server generates `ActiveTower` in `Workspace`.
2. Players spawn and climb randomized obstacle floors.
3. Touching the top goal awards `Wins`.
4. Round timer expires.
5. Tower is regenerated and a new round begins.

### POC Scope (Intentionally Small)

Included:

1. Shared config module (`GameConfig`).
2. Starter segment definitions (`SegmentLibrary`).
3. Tower generation system (`TowerGenerator`).
4. Round orchestration and win awarding (`RoundController`).

Not included yet:

1. Final UI polish.
2. Hazard kill parts.
3. Economy/shop systems.
4. Matchmaking/monetization.

### Why This POC Matters

This proves the full stack works together:

- Codex can edit local Luau files.
- Script Sync can mirror them into Studio.
- Studio can run the game loop.
- MCP can support deeper tooling/automation.

Once this POC is stable, we expand into Phase 2 features (difficulty scaling, hazards, better UI, and progression).
