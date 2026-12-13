# Hammer MCP Ultimate — local plugin bundle

This bundle contains the plugin and marketplace catalogs for local ChatGPT/Codex and Claude Code on Windows. Extract it to a permanent folder on the PC running Hammer; the marketplace must remain available for updates. Review the included license and scripts before enabling local tools.

## ChatGPT desktop / Codex

Open the extracted folder as a trusted local project in ChatGPT desktop, restart the app, then find **Contextary Hammer MCP** in Plugins and install **Hammer MCP Ultimate**. Availability depends on your client and workspace policy. In Codex CLI, run these from the extracted folder:

```powershell
codex plugin marketplace add .
codex plugin add hammer-mcp-ultimate@contextary-hammer
```

Start a new local chat and run **hammer-setup**. Public OpenAI directory submission requires separate partner approval; a downloadable marketplace bundle is not a public directory listing.

## Claude Code

From the extracted folder:

```powershell
claude plugin marketplace add .
claude plugin install hammer-mcp-ultimate@contextary-hammer
```

Start a fresh local session and invoke `/hammer-mcp-ultimate:hammer-setup`. This Claude Code package does not configure Claude Desktop.

## Finish setup

The setup skill runs a local diagnostic, reuses a full installation when present, and silently installs the full official application when requested. It does not activate a license or sign you in automatically. Reconnect the MCP server after installation. Complete sign-in with `account_sign_in`; check `account_status`. Start a trial or activate a license yourself in the app Account page or installed CLI. Attach Hammer through the desktop app and reconnect before asking for edits.

If the MCP connection cannot start before setup, run the setup script directly from this bundle:

```powershell
powershell.exe -NoProfile -File .\plugins\hammer-mcp-ultimate\scripts\doctor.ps1 -Json
powershell.exe -NoProfile -File .\plugins\hammer-mcp-ultimate\scripts\setup.ps1
```

Respect execution policy and normal approvals. No execution-policy bypass is required or provided.

Requires a local Windows executor, supported Garry's Mod Hammer/Hammer++, and an active Hammer MCP Ultimate trial or license for mapping tools. This package cannot connect a web/mobile or cloud chat to localhost. A ready diagnostic report checks installed components only; it does not verify account access or editor attachment.

## First prompt

> Review my open map for leaks, blocked routes and missing content without changing or compiling it. Show the three most important findings and the evidence for each.

[Product and account](https://contextary.dev) · [Official Windows installers](https://github.com/Contextary/Hammer-MCP-Ultimate-Download/releases)
