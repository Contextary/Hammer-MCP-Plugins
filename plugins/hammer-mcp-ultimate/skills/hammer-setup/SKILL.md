---
name: hammer-setup
description: Set up or repair Hammer MCP Ultimate for ChatGPT desktop and local Codex on Windows, including full application installation and account sign-in.
---

# Set up Hammer MCP Ultimate

This plugin requires a local Windows executor on the PC running Hammer or Hammer++. Cloud chats, web/mobile execution, WSL and remote hosts cannot operate this editor through this plugin. Explain that limitation if the current executor is elsewhere.

1. Run bundled `scripts/doctor.ps1 -Json` first, resolved relative to this skill's plugin root. It only inspects local installation files; it does not start the server, contact the network, inspect credentials or verify licensing. Exit 1 means setup needs attention. Shareable output omits personal paths and account details. If installation is needed, use bundled `scripts/setup.ps1` when the user requests setup. Run it with Windows PowerShell. It silently installs the **full application** (desktop app, CLI, native components and bundled runtimes), not a CLI copy. It reuses existing installations and credentials. Do not download or run unverified installers yourself. `-WhatIf` describes setup without downloading or installing; `-Tag vX.Y.Z` pins a stable release. Only use `-Upgrade` when the user requests an upgrade. An all-users upgrade requires the official installer and administrator approval. Respect execution policy and host approvals; never bypass them.
2. The helper does not start the app. Reconnect the plugin MCP server (or start a new local chat) after installation. The launcher starts the installed CLI with `--stdio --auto` and keeps all normal server entitlement checks.
3. Call `account_status`. If sign-in is needed, call `account_sign_in` and let the user complete the browser flow on this PC, then check `account_status`. Never collect a password or license key in chat. Starting a trial and redeeming a license are user actions in the app Account page or installed CLI. Do not activate, redeem or log out automatically.
4. Ask the user to open Hammer / Hammer++ and attach it through the app if necessary. Restart this MCP connection after Hammer has a shell channel: `--auto` selects a running editor at server startup. Call `hammer_status` before map work. If several editors are open, let the user select one with the desktop app and use its authenticated HTTP client config instead of assuming the first editor is correct.
5. Continue with the packaged hammer-mapping skill. Preserve tool approvals, backups, compile confirmation and content/packing permissions.

The app's HTTP server defaults to `http://127.0.0.1:47800/mcp` and normally requires its generated bearer token. This plugin uses local stdio instead; do not disable HTTP authentication or copy a token into plugin files. Do not expose the port through a tunnel as a setup shortcut.
