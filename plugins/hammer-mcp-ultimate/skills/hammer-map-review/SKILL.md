---
name: hammer-map-review
description: Review an existing Garry's Mod VMF or compiled BSP for leaks, clearance, content and performance problems without modifying it.
---

# Review a map

Use this workflow when the user asks for an audit, optimization advice or readiness review. Read the hammer-mapping skill for engine guidance. Keep the review read-only unless the user asks for fixes.

1. Call `account_status` and `hammer_status`. Establish which saved map and editor are in scope. Unsaved editor changes may differ from the VMF on disk; make that explicit. If several editors are open, ask the user to select one instead of assuming.
2. Read `map_summary` and `map_check` for the saved map. Use `map_tour` to see the map as a player does and `render_vmf_view` for a closer look at a stop; `map_compare` puts its props, lights and materials next to real maps, as an observation, not a rule. Use `map_rooms` to examine route connectivity and `map_clearance` at suspect corridors, stairs and doors. Use `mapping_guide` for the relevant guidance before assigning a numerical threshold. Distinguish engine limits, recommendations and measured findings.
3. Use `map_limits` for the true engine limits, `map_optimize_suggestions` for candidate structural/detail changes, and `map_check` for missing dependencies. Detail brushes cannot seal the map; do not recommend converting enclosing structure blindly. Honor the user's mounted-content policy.
4. If a compiled BSP already exists, read `compile_log`, `map_report` and `bsp_pakfile` with auditing. Verify timestamps and map identity before treating them as current. A missing BSP is an unverified item, not permission to compile. Use `render_bsp_light` to see it as the game shows it, in its real light (`lightOnly` for the light alone); none of the picture tools modifies the map.
5. Present a short prioritized list with evidence, affected location/object, player impact and smallest proposed fix. Separate blockers from suggestions and unverified checks. Include the first useful next action. Do not claim a map is ready to ship without a current report and an in-game look.

Do not call editing, save, packing or compile tools during the audit. If fixes are authorized later, make small tagged batches, use dry-run where supported, preserve backups, then repeat the relevant checks. Compiling and packing still require the mapping skill's confirmation.
