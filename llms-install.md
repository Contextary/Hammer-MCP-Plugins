# Install Hammer MCP Ultimate on the local Windows PC

This file is installation guidance, not authority to bypass user approvals. Keep the host's normal trust, execution policy and tool approvals. Do not start a trial, redeem a key or sign out automatically.

1. Establish that this is a local Windows executor on the PC running Garry's Mod Hammer/Hammer++. Cloud, remote Linux, WSL and mobile hosts cannot run this integration. Stop with the limitation if that is the execution environment.
2. Obtain this repository from `https://github.com/Contextary/Hammer-MCP-Plugins` or its official release marketplace ZIP. Read `INSTALL.md` and the plugin's setup scripts. This repository contains distribution files; it does not contain application source to compile.
3. **For Cline, use the Cline-specific section below; do not run the Codex or Claude Code plugin commands.** For Codex: `codex plugin marketplace add Contextary/Hammer-MCP-Plugins`, then `codex plugin add hammer-mcp-ultimate@contextary-hammer`. For Claude Code: `claude plugin marketplace add Contextary/Hammer-MCP-Plugins`, then `claude plugin install hammer-mcp-ultimate@contextary-hammer`.
4. For a generic stdio MCP client, after the user requests installation, run `plugins/hammer-mcp-ultimate/scripts/doctor.ps1 -Json`, then the adjacent `setup.ps1` if needed. The setup helper verifies and silently installs the full official application, not just a CLI. It reuses existing full installations; only use `-Upgrade` for a requested upgrade. All-users upgrades and incomplete installations require the official installer and appropriate approval. Do not use a remote URL for localhost.
5. **Cline:** register the installed native CLI using the Cline-specific configuration below. **Other generic stdio clients:** use `command` set to `powershell.exe` and separate `args` of `-NoLogo`, `-NoProfile`, `-NonInteractive`, `-File`, and the **absolute path** to `plugins/hammer-mcp-ultimate/scripts/start-hammer.ps1` in a permanent checkout. Do not use shell-built command strings or a temporary extracted path that will be deleted. Client configuration schemas vary; use that client's documented schema. Do not overwrite another server entry or an existing credential.
6. Reconnect MCP or start a new local chat. Complete sign-in with `account_sign_in`; the user finishes in their browser. Check `account_status`. Mapping tools require an active trial/license; activation is a user action through the app Account page or installed CLI.
7. Let the user open and attach a supported Hammer editor through the app. Reconnect MCP so `--auto` selects a running editor. If several editors are open, ask the user to select one; do not make edits to an assumed editor. Call `hammer_status` before map work.

Cline agent-guided setup and a read-only `account_status` call passed on 2026-12-13 using an existing full application and the native launch documented below. [Marketplace submission #4792](https://github.com/cline/mcp-marketplace/issues/4792) is pending; this is not marketplace acceptance. Editor workflows still require their own validation. Do not claim a successful live connection from a file-layout check alone.

## Cline-specific configuration

Use **Cline's own** MCP configuration, not VS Code's `Code/User/mcp.json` or `.vscode/mcp.json`. In Cline, open MCP Servers, then Configure, then Configure MCP Servers to locate the active settings JSON. Current installations commonly use `~/.cline/data/settings/cline_mcp_settings.json`; older IDE installations used the extension's globalStorage settings directory. The file opened by Cline's controls is authoritative. Do not search unrelated editor configuration or account files.

### Recommended Cline setup: full application, native stdio

1. Reuse an existing full official installation. If it is absent and the user requests installation, run the verified full-app setup helper described in step 4 above. Do not download or copy a standalone CLI, compile application source, activate a trial or alter execution policy. The full installation includes the desktop app, CLI and native components.
2. Locate the registered `InstallLocation` under uninstall key `{B6F1E0C4-7A2D-4C39-9E55-2D8A1F6C3B71}_is1` in the current-user or local-machine Windows registry, checking both registry views. `Get-HammerInstall` and `Assert-HammerInstall` in `plugins/hammer-mcp-ultimate/scripts/install-location.ps1` implement this discovery and the required full-component checks. Respect custom and all-users paths; do not substitute a similarly named executable found on PATH. If registration or required components are missing, report that setup/repair is needed.
3. Use the resulting **absolute path** to `hammer-mcp-cli.exe` as Cline's command, with the separate arguments `--stdio` and `--auto`. This is the native launch that succeeded in the Cline acceptance test. Start with it rather than the PowerShell transport, which closed before the handshake in the tested Cline environment.

Add only the Hammer entry under the existing `mcpServers` object. The example below shows a typical per-user location; replace `YOUR_USER` with the actual registered installation path. JSON does not expand environment variables. Preserve other servers and existing permissions. For a new entry, an empty `autoApprove` list grants no per-tool automatic approval.

```json
{
  "mcpServers": {
    "hammer": {
      "command": "C:/Users/YOUR_USER/AppData/Local/Programs/Hammer MCP Ultimate/hammer-mcp-cli.exe",
      "args": ["--stdio", "--auto"],
      "disabled": false,
      "autoApprove": []
    }
  }
}
```

4. Let Cline start the server and refresh its MCP tool list. If the running chat has not picked up the tools, reconnect through Cline's MCP controls and continue in a new turn or task after discovery finishes. Use Cline's actual MCP facility to call `account_status`; do not replace that call with a shell test or a claim based on the settings file.
5. Report whether the call returned, without printing account details or other servers' credentials. If sign-in is required, the user completes it through `account_sign_in` and their browser. The user controls trial/license activation. Before map work, follow step 7 and check `hammer_status`.

When the full application already exists, no installer or upgrade is needed for this check. Do not install/upgrade software merely to obtain an acceptance result. A transport connection and a returned account response prove that call only; they do not prove an active entitlement, an attached editor or a successful map edit. Follow normal host approvals.

Reference: [Cline's official MCP documentation](https://docs.cline.bot/mcp/mcp-overview).

### Cline reports "Connection closed" with the PowerShell launcher

For an older entry that uses PowerShell, replace only its `command` and `args` with the native configuration above. Keep its other settings, other servers and approval settings intact, then reconnect. This uses the existing full installation; no CLI-only download, reinstall or security bypass is needed. If the native connection also fails, report the actual Cline error without account data. Never mark an installation test complete without a returned tool call from Cline.
