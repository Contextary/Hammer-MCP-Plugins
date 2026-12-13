---
name: mapping-review
description: Review user-supplied Garry's Mod or Source map screenshots, layouts and notes in chat, and suggest an evidence-based manual inspection plan.
---

# Review the supplied mapping information

This is an instruction-only workflow. Work from information supplied in the conversation. Do not claim to inspect the live editor or execute diagnostics. Do not request private maps or personal account information. If the user needs live editor tools, explain that the separate Hammer MCP Ultimate integration is available from the linked product documentation; installing this guide does not connect it.

1. Establish the intended game, gamemode, editor and player experience from the supplied information. Ask only for missing context that materially affects the review. Distinguish a screenshot, saved-map description and an actual in-game observation; one does not prove the others.
2. Check the visible or described layout for route connectivity, spawn access, door and stair clearance, sightlines and useful landmarks. When dimensions are unavailable, describe what the mapper should measure rather than inventing measurements.
3. Review the sealing explanation: structural world brushes must enclose the playable space. Detail brushes and displacements do not seal it. Do not propose a giant enclosing box or indiscriminate conversion of enclosing brushes to detail as a leak repair.
4. Review the supplied lighting and content evidence. A viewport screenshot does not establish that baked lighting, cubemaps or packed dependencies are correct. Separate missing-content symptoms from confirmed missing files and respect the mapper's rights to use and distribute assets.
5. Prioritize a few findings. For each, provide the evidence supplied, its likely player impact, the smallest manual check or proposed change, and what would confirm the result. Label hypotheses as hypotheses. Do not give an engine budget or numeric threshold from memory when the build is unclear; recommend verifying against the relevant engine/compiler documentation.
6. End with a short inspection plan. A proposed repair is not an applied change. A compiled artifact is not a playtest. Reserve readiness claims for current build evidence and an actual in-game inspection supplied by the user.
