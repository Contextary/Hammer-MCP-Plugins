---
name: hammer-compile-doctor
description: Explain VBSP, VVIS and VRAD errors, leaks, engine-limit overruns and stale BSP output from an existing Hammer compile without rerunning it automatically.
---

# Diagnose a compile

1. Call `account_status` and `hammer_status` to identify the map and access. Read `compile_log` for the requested log or the map's current log. Confirm timestamps and whether it belongs to the failing run. Ask for the path if there is no log; do not fabricate one or compile just to obtain it.
2. Identify the first causal failure and the stage that stopped. Missing later output often follows an earlier error. Report actual log limits and counts instead of replacing them with generic budgets. Use `mapping_guide` for compiler, brushwork, visibility or lighting guidance as appropriate.
3. For a leak, use `leak_trace` and `map_check` to locate the route to the void. Check that the pointfile is from the relevant run. Explain that func_detail/displacements do not seal the world and that a giant surrounding box is not a proper leak repair.
4. For missing content, use `map_check` and `find_assets` before suggesting paths. When vbsp stops at a limit run `map_limits` with `tryFixes=true` instead of guessing a fix. For visibility or compile-time pressure use `map_optimize_suggestions`; for lighting cost read `map_report` on an existing, current BSP. An older BSP does not establish that the latest compile passed.
5. Give the cause, the evidence and the smallest repair plan. State which stages or outputs remain unverified. If asked to fix, follow hammer-mapping's tagged, reversible edit loop. Ask before a compile or pack operation. After an authorized compile, inspect its new log and `map_report`, then obtain an in-game look before claiming completion.

Do not automatically run compile sequences, install compilers, change game configuration or delete outputs. Do not suppress a warning just to make the report look clean.
