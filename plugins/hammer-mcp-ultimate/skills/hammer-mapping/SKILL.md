---
name: hammer-mapping
description: Use when building, reviewing, optimising or compiling a Garry's Mod / Source map (.vmf) through the Hammer MCP server - brushwork and grid, scale, func_detail / hint / areaportal visibility, lighting and lightmapScale, cubemaps, displacements, entities and I/O, performance limits, materials and packing, GMod spawns / mounts / Workshop, compile errors, level design.
---

# Hammer mapping essentials

The source of truth is the MCP tool `mapping_guide` (no args = index, `topic` = one file, `search` = matching lines).
This page is the short version; read the topic before you act on a number you are unsure of. Numbers carry provenance:
engine (code or compiler limit), valve (guidance), convention (what this server assumes), rule of thumb, measure (ask a tool).

## Loop

1. `hammer_status`, then `map_summary` / `map_objects` for an existing map; `vmf_new` for a new one.
2. Many ops per `map_edit` call, each batch tagged; `dryRun` big ones; reload. Houses: op `building` (with `roof`, `window`, `trim`, `stairwell` for your own walls); doorways: op `opening`; one model for another: op `swap_model`; pick objects with `where`. All ops in full: topic map-edit-ops.
3. Look: `map_tour` shows the saved map at eye height in one call, `render_vmf_view` any place closer, both without Hammer;
   `set_camera` / `orbit_camera` show the open map in Hammer++. Fix the worst thing you see and look again.
4. `map_check` (leaks, brushes, textures, entity names, missing files, models, light, reach), `map_clearance` on corridors, doors and stairs, then fix and look again.
5. Compile only on the saved map and only after asking the user: `run_compile`, then `compile_log` and `map_report`.
   Done = overall pass plus a look in game.

## Scale and grid (topic scale-and-grid)

- Z up. Player 32x32x72 (crouch 36, eye 64). Step height 18, walkable slope normal Z >= 0.7. [engine]
- Door 64x112, walls 16, ceilings 128-256, corridors 128+, stairs rise 8 run 12, grid 8 or 16. [convention]
- World extent is -16384..16384 per axis; 32768 is the total, not "from the origin". [engine]

## Brushwork and visibility (brushwork, visibility)

- World brushes cut visleaves; func_detail does not and never seals. Detail everything that does not separate rooms.
- nodraw all hidden faces; skybox faces only on the sealed sky; clip / playerclip to smooth the player.
- Areaportal at doors (airtight, touches both areas), hint across the diagonal in corners, occluders last (run-time cost).
- A leak stops vvis. `map_check` finds it without compiling; `leak_trace` explains a compile leak.

## Lighting and cubemaps (lighting, cubemaps)

- Light every area; light_environment outdoors needs sealed sky faces. Look up light keys with `fgd_class`.
- lightmapScale default 16; 32-64 roads, terrain, rock; 8 only detailed interiors. See `map_report` for the real bill.
- env_cubemap per space at head height; built in game (buildcubemaps) and stored in the .bsp.

## Displacements, entities, performance (displacements, entities-and-io, performance)

- Displacements: power 3 default, four-sided base, sewn edges, nodraw backing (they seal nothing).
- Outputs: `target,Input,param,delay,times` (-1 = always); never a double quote inside a value; check names with `fgd_class`.
- Real maps stop at 65536 vertices or 65536 T-junction indices, not at brushes (65535). `map_limits` measures them with vbsp on
  a copy; `tryFixes=true` finds the smallest fix that works on this map. Edicts at run time: 8192 in Garry's Mod.
- prop_static is the cheapest, not free; func_detail lowers vertices but can add T-junction indices (vbsp `-noTJuncsDetail` cures that).

## Content and GMod (materials-and-packing, gmod-specifics)

- Never invent paths: `theme_assets`, `find_assets`, `model_info`; look with `texture_sheet` / `model_sheet`.
- Purple/black checker = content not mounted or not packed: `map_check` names the file, then mount or `pack_bsp` (dry-run first, ask).
- Base game is never packed; mounted content only if the user turned Pack on.
- Spawns and doors depend on the gamemode; DarkRP jobs spawn through Lua. `.nav` is never compiler-made.

## Habits

- Say where a number comes from. Not sure of it: measure it or say so.
- Small reversible steps; every write keeps a backup in the map's History folder; `map_history` shows what changed and restores one.
- Do not claim "done" without `map_report` and a look.
