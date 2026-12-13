---
name: hammer-setup
description: Set up the full local Windows Hammer MCP Ultimate application for Gemini CLI, preserve approvals and guide user-completed sign-in.
---

# Set up Hammer MCP Ultimate for Gemini CLI

This skill belongs to the hammer-mcp-ultimate Gemini extension. Resolve its extension root from this skill's location (two parent folders); the existing setup helpers are under plugins/hammer-mcp-ultimate/scripts in that root. Do not resolve them against the user's map workspace.

1. Establish that this is a local Windows executor on the Hammer PC. Explain the limitation on other platforms or remote/cloud execution.
2. Run the bundled doctor.ps1 with -Json using Windows PowerShell. This only inspects registered full-app components; it does not check entitlement or start a server. If setup is needed and the user requests installation, run the adjacent setup.ps1. It validates the official release identity, size and SHA-256, then silently installs the complete desktop app, CLI, native components and runtimes. Reuse an existing full installation. Use -Upgrade only for a requested upgrade. All-users or incomplete installations need the official installer and normal administrator approval. Preserve execution policy, credentials and host approvals.
3. Connecting never installs or upgrades software. After setup, reconnect the hammer MCP server or restart the Gemini session. The bundled bridge discovers the registered full installation and starts its native CLI over stdio.
4. Call account_status. If needed, use account_sign_in and let the user finish the browser flow. The user controls trial/license activation. Never collect passwords or license keys, automatically redeem a key, start a trial or sign out.
5. Let the user open and attach their supported Hammer editor through the app. Reconnect so --auto sees it, then call hammer_status. If several editors are open, let the user select one; do not edit an assumed map.
6. Continue with hammer-mapping. Preserve dry runs, backups, tool approvals and explicit compile/packing confirmation. Use hammer-map-review for a read-only audit.

The extension uses local stdio. Do not copy HTTP bearer tokens into extension files, disable authentication or expose localhost through a tunnel.
