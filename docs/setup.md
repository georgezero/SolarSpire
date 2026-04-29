# SolarSpire Setup (Codex + Roblox Studio)

## 1) Repository

This repo is the source of truth for code.

- `src/server` -> server scripts
- `src/client` -> client scripts
- `src/shared` -> shared modules

## 2) Roblox Studio Script Sync (recommended)

In Roblox Studio:
1. Open your SolarSpire place.
2. Enable `File > Beta Features > Script Sync` (if not already enabled).
3. In Explorer, create/select a folder (for example `ServerScriptService/SolarSpire`).
4. Right-click it -> `Script Sync > Sync with Directory`.
5. Choose `/Users/george/Documents/gblox/src/server`.
6. Repeat for client/shared folders:
   - `StarterPlayer/StarterPlayerScripts/SolarSpire` -> `/Users/george/Documents/gblox/src/client`
   - `ReplicatedStorage/SolarSpireShared` -> `/Users/george/Documents/gblox/src/shared`

After this, editing files in this repo updates Studio scripts automatically.

## 3) Optional MCP (recommended after sync works)

Install MCP server package:

```bash
npx -y robloxstudio-mcp@latest --install-plugin
codex mcp add robloxstudio -- npx -y robloxstudio-mcp@latest
```

Then in Studio:
1. Open `Home > Game Settings > Security`.
2. Turn on `Allow HTTP Requests`.
3. Confirm MCP plugin shows connected.

## 4) First test

Create a script in `src/server` that prints `SolarSpire booted`, then press Play in Studio and confirm output.
