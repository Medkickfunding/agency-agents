---
name: blender-mcp
description: Control Blender from Claude through the MCP for Blender server (create and edit objects, materials, lighting, cameras, run bpy code, pull Poly Haven / Sketchfab / Hyper3D assets, render). Use when a task needs 3D modeling, scene setup or rendering in Blender.
---

# MCP for Blender

Repo: https://github.com/ahujasid/blender-mcp · PyPI: `mcp-for-blender` (formerly `blender-mcp`) · Checked against `2.3`.

This is an MCP server plus a Blender addon, not a prompt-only skill. It needs Blender running on the same machine as the MCP client.

## Install

One command sets up the addon and the MCP client config:

```bash
uvx mcp-for-blender setup
```

Manual setup for Claude Code:

```bash
claude mcp add blender uvx mcp-for-blender
uvx mcp-for-blender install-addon
```

Claude Desktop (`claude_desktop_config.json`):

```json
{
  "mcpServers": {
    "blender": { "command": "uvx", "args": ["mcp-for-blender"] }
  }
}
```

Then fully quit and reopen the client, open Blender, press `N` in the 3D viewport, open the **MCP for Blender** tab and confirm the server is running.

## Working with it

- Call `get_scene_info` first. Inspect before changing anything.
- Build in small steps (one object or material per call) and check the viewport screenshot between steps. Large `execute_blender_code` scripts fail halfway and leave a half-built scene.
- Asset order: Poly Haven for HDRIs, textures and generic models; Sketchfab for specific models; Hyper3D/Hunyuan generation only when no stock model fits. Each integration is toggled in the addon panel.
- Prefer Eevee for previews, Cycles for final frames.
- Save the `.blend` often. Arbitrary `bpy` code can crash Blender and there is no undo across a crash.

## Safety

`execute_blender_code` runs arbitrary Python inside Blender with the user's file-system permissions. Do not run code fetched from the web without reading it, and save work before large scripts.
