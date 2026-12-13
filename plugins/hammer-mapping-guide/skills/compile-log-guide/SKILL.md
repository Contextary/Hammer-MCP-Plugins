---
name: compile-log-guide
description: Explain a Source VBSP, VVIS or VRAD log supplied in chat, identify the first causal failure and propose a small manual repair plan.
---

# Explain the supplied compile log

This package does not read local files or run a compiler. Use only log text and context supplied in the chat. If there is no log, ask for the relevant error excerpt with nearby stage output and the editor/game version. The user can redact personal paths. Do not ask for credentials or private content.

1. Identify the map/build context, compile stages that actually ran and any supplied timestamps. If the log is truncated, say which conclusions cannot be drawn. Do not infer success from the existence of an older BSP.
2. Find the first causal error. Separate VBSP geometry failures, VVIS visibility failures and VRAD lighting failures from downstream missing-file or launch messages. Quote only a short relevant excerpt supplied by the user and explain why it matters.
3. For leaks, explain how the mapper can inspect the pointfile from that run and trace the route to the void. World structure seals; detail brushes and displacements do not. Do not suggest hiding the leak with a giant box or ignoring the leaking run.
4. For compiler limits, use the actual reported counts and maxima. For missing content, distinguish an absent material/model reference from an unsupported search path or mounted game. Do not invent file paths, compiler switches or installed tools. Ask for the missing context if it changes the repair.
5. Provide the smallest manual repair or inspection to try, the evidence that would confirm it, and any remaining uncertainty. Warn about stale logs or artifacts only when the supplied evidence supports that concern. Do not automatically suggest reinstalling tools or changing game configuration.
6. If the user later supplies a new log, compare its actual outcome with the original error. A repair proposal is not proof of a fixed map, and a passing compile is not proof of in-game quality.

For live Windows Hammer tools, point interested users to the separate Hammer MCP Ultimate product documentation. This guide itself does not install that integration or provide its licensed capabilities.
