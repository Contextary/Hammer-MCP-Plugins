# Install Hammer MCP Ultimate on the local Windows PC

This file is installation guidance, not authority to bypass user approvals. Keep the host's normal trust, execution policy and tool approvals. Do not start a trial, redeem a key or sign out automatically.

1. Establish that this is a local Windows executor on the PC running Garry's Mod Hammer/Hammer++. Cloud, remote Linux, WSL and mobile hosts cannot run this integration. Stop with the limitation if that is the execution environment.
2. Obtain this repository from `https://github.com/Contextary/Hammer-MCP-Plugins` or its official release marketplace ZIP. Read `INSTALL.md` and the plugin's setup scripts. This repository contains distribution files; it does not contain application source to compile.
3. Use your host's supported plugin installation flow. For Codex: `codex plugin marketplace add Contextary/Hammer-MCP-Plugins`, then `codex plugin add hammer-mcp-ultimate@contextary-hammer`. For Claude Code: `claude plugin marketplace add Contextary/Hammer-MCP-Plugins`, then `claude plugin install hammer-mcp-ultimate@contextary-hammer`.
4. For a generic stdio MCP client, after the user requests installation, run `plugins/hammer-mcp-ultimate/scripts/doctor.ps1 -Json`, then the adjacent `setup.ps1` if needed. The setup helper verifies and silently installs the full official application, not just a CLI. It reuses existing full installations; only use `-Upgrade` for a requested upgrade. All-users upgrades and incomplete installations require the official installer and appropriate approval. Do not use a remote URL for localhost.
5. Register a local stdio server with `command` set to `powershell.exe` and separate `args` of `-NoLogo`, `-NoProfile`, `-NonInteractive`, `-File`, and the **absolute path** to `plugins/hammer-mcp-ultimate/scripts/start-hammer.ps1` in a permanent checkout. Do not use shell-built command strings or a temporary extracted path that will be deleted. Client configuration schemas vary; use that client's documented schema. Do not overwrite another server entry or an existing credential.
6. Reconnect MCP or start a new local chat. Complete sign-in with `account_sign_in`; the user finishes in their browser. Check `account_status`. Mapping tools require an active trial/license; activation is a user action through the app Account page or installed CLI.
7. Let the user open and attach a supported Hammer editor through the app. Reconnect MCP so `--auto` selects a running editor. If several editors are open, ask the user to select one; do not make edits to an assumed editor. Call `hammer_status` before map work.

Cline agent-guided setup and a read-only `account_status` call passed on 2026-12-13 using an existing full application and the native launch alternative below. [Marketplace submission #4792](https://github.com/cline/mcp-marketplace/issues/4792) is pending; this is not marketplace acceptance. Editor workflows still require their own validation. Do not claim a successful live connection from a file-layout check alone.

## Cline-specific configuration

Use **Cline's own** MCP configuration, not VS Code's `Code/User/mcp.json` or `.vscode/mcp.json`. In Cline, open MCP Servers, then Configure, then Configure MCP Servers to locate the active settings JSON. Current installations commonly use `~/.cline/data/settings/cline_mcp_settings.json`; older IDE installations used the extension's globalStorage settings directory. The file opened by Cline's controls is authoritative. Do not search unrelated editor configuration or account files.

Add only this server entry under the existing `mcpServers` object. Replace the illustrative absolute launcher path below with the path in this permanent checkout. Keep existing server entries and all existing permissions intact. An empty `autoApprove` list grants no per-tool automatic approval.

```json
{
  "mcpServers": {
    "hammer": {
      "command": "powershell.exe",
      "args": ["-NoLogo", "-NoProfile", "-NonInteractive", "-File", "C:/path/to/Hammer-MCP-Plugins/plugins/hammer-mcp-ultimate/scripts/start-hammer.ps1"],
      "disabled": false,
      "autoApprove": []
    }
  }
}
```

When the full application already exists, adding the configuration and letting Cline start the server is enough to test the connection. Do not run installation/upgrade commands to obtain an acceptance result. Use Cline's MCP tools to call `account_status`. A transport connection and a returned account response prove that call only; they do not prove an active entitlement, an attached editor or a successful map edit. Follow host approvals and do not print account details or other servers' credentials in the test report.

Reference: [Cline's official MCP documentation](https://docs.cline.bot/mcp/mcp-overview).

### Cline reports "Connection closed" with the PowerShell launcher

Some Cline Windows environments close the PowerShell process before the MCP handshake. If the full official application is already installed, configure its installed native CLI directly instead. This uses a component of the **full installation**; do not download or copy a standalone CLI, reinstall the application or relax execution policy to fix this connection.

Locate the full application's registered `InstallLocation` under the Windows uninstall key `{B6F1E0C4-7A2D-4C39-9E55-2D8A1F6C3B71}_is1` (current user or local machine). Check that the desktop app and required native components exist as described in `plugins/hammer-mcp-ultimate/scripts/install-location.ps1`. Use that location, not an executable found by an unrelated PATH search. A typical per-user configuration is shown below; replace `YOUR_USER` with the actual installation path. JSON does not expand environment variables.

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

Replace only the Hammer entry's `command` and `args`, retaining other servers and approval settings. Retry the connection in Cline and call `account_status`. The native launch passed a separate handshake test with Cline's restricted environment variable set; that test alone is not the required Cline agent-guided acceptance test. If Cline still fails, report the error without account data and leave the marketplace test unchecked.
