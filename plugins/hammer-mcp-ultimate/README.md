# Hammer MCP Ultimate plugin

[![Indexed on TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-contextary-hammer-mcp-plugins-65a207e1/badge.svg)](https://www.tensorblock.co/mcp/servers/github-contextary-hammer-mcp-plugins-65a207e1)

Use an AI assistant to inspect and edit Garry's Mod maps in Hammer and Hammer++ on your Windows PC. Includes setup, mapping guidance, a read-only map review workflow and compile diagnosis.

Requires a local Windows executor, a supported Hammer editor and an active Hammer MCP Ultimate trial or license. This is commercial software from Contextary; it is not affiliated with Valve, OpenAI or Anthropic.

## Start here

Install from the provided marketplace using your host's plugin controls, then run **hammer-setup**. Setup silently installs the full application when requested. It verifies the official download's SHA-256 and preserves existing sign-in and settings. Reconnect MCP after setup. Complete sign-in yourself with `account_sign_in`, then check `account_status`. Start a trial or activate a license in the app Account page or installed CLI. Attach Hammer using the desktop app and reconnect so the server selects the editor.

From an extracted marketplace bundle, Claude Code users run `claude plugin marketplace add .` and `claude plugin install hammer-mcp-ultimate@contextary-hammer`, then invoke `/hammer-mcp-ultimate:hammer-setup` in a fresh session. ChatGPT/Codex users run the **hammer-setup** onboarding skill. Local execution must occur on the PC running Hammer. Web/mobile and cloud chats cannot operate your editor through this plugin.

## Try it

- “Review my open map for leaks, blocked routes and missing content. Do not edit or compile anything.”
- “Explain the first error in my latest compile log and propose the smallest fix. Do not run another compile.”
- “Inspect my map's room connections and identify any inaccessible spawn areas.”

Use **hammer-map-review** for an audit, **hammer-compile-doctor** for a failing build and **hammer-mapping** for editing. Compiles and packing require confirmation; edits preserve map backups. Tool approvals and server licensing still apply.

## Diagnose setup

```powershell
powershell.exe -NoProfile -File .\scripts\doctor.ps1 -Json
```

Run inside this plugin's installed directory. The report checks local components without network requests or starting Hammer/MCP. It omits paths, account details and tokens. Exit 0 means the component checks pass; exit 1 means something needs attention. It does not certify account access, attachment or a live mapping session. Execution policy remains in effect.

Official downloads and product information: [contextary.dev](https://contextary.dev) · [Windows releases](https://github.com/Contextary/Hammer-MCP-Ultimate-Download/releases).
