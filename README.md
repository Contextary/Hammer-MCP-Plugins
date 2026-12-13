# Hammer MCP Ultimate plugins

<img src="plugins/hammer-mcp-ultimate/assets/logo.png" alt="Hammer MCP Ultimate" width="96" />

Connect local AI assistants to **Garry's Mod Hammer and Hammer++ on Windows**. Inspect maps, review routes and clearance, diagnose compile problems, and make controlled edits with backups and approvals.

[Product and account](https://contextary.dev) · [Plugin downloads](https://github.com/Contextary/Hammer-MCP-Plugins/releases) · [MCP Registry](https://registry.modelcontextprotocol.io/v0.1/servers?search=io.github.Contextary%2Fhammer-mcp-ultimate) · [Full Windows application](https://github.com/Contextary/Hammer-MCP-Ultimate-Download/releases) · [Installation guide](INSTALL.md)

This is the public distribution repository for Contextary's plugin packages, marketplace catalogs and setup helpers. The application/server source is not included. **Commercial software: mapping tools require an active Hammer MCP Ultimate trial or license.**

## Install with Codex

```powershell
codex plugin marketplace add Contextary/Hammer-MCP-Plugins
codex plugin add hammer-mcp-ultimate@contextary-hammer
```

Start a new **local Windows** session and run the **hammer-setup** onboarding skill. In ChatGPT desktop, you can instead open an extracted [marketplace bundle](https://github.com/Contextary/Hammer-MCP-Plugins/releases/latest) as a local project, restart the app, and find **Contextary Hammer MCP** in Plugins. Client availability and workspace policy apply.

## Install with Claude Code

```powershell
claude plugin marketplace add Contextary/Hammer-MCP-Plugins
claude plugin install hammer-mcp-ultimate@contextary-hammer
```

Start a new local session and invoke `/hammer-mcp-ultimate:hammer-setup`. This package configures Claude Code, not Claude Desktop.

## Cline

Use [the Cline-specific installation guidance](llms-install.md#cline-specific-configuration) to add the documented local launcher to **Cline's** active `cline_mcp_settings.json`, preserving other servers and approvals. Do not put that entry in VS Code's own MCP settings. Reuse an existing full application, reconnect the server and verify `account_status` from Cline before claiming success.

## Instruction-only mapping companion

**Hammer Mapping Guide by Contextary** is a separate skills-only plugin for reviewing mapping material and compile logs supplied in chat. It does not install or connect the local editor tools. Install `hammer-mapping-guide@contextary-hammer` from this repository marketplace; see its [README](plugins/hammer-mapping-guide/README.md). Curated-directory review is separate from repository availability.

## What setup does

The setup skill checks your local installation first. When installation is requested, it downloads and silently installs the **full Windows application**: desktop app, CLI, native components and bundled runtimes. It validates the official release identity, file size and GitHub SHA-256 digest before running the installer, and verifies the registered version afterward. Existing installations, settings and credentials are preserved.

Sign-in remains a user action. Reconnect MCP after setup, use `account_sign_in`, and check `account_status`. Start a trial or activate a license in the app Account page or installed CLI. Attach the supported Hammer editor through the app and reconnect before mapping. Tool approvals and compile/packing confirmations remain in place.

If MCP cannot connect before setup, download and extract the marketplace ZIP and follow [the direct setup commands](INSTALL.md#finish-setup). There is no execution-policy bypass, automatic license activation or hosted relay.

## Included workflows

| Skill | Purpose |
|---|---|
| `hammer-setup` | Full-app setup, local diagnostics and account guidance |
| `hammer-mapping` | Scale, brushwork, lighting, assets and the reversible editing loop |
| `hammer-map-review` | Read-only map audit with concrete evidence |
| `hammer-compile-doctor` | Diagnose an existing VBSP/VVIS/VRAD log without automatically compiling |

Try: **“Review my open map for leaks, blocked routes and missing content. Do not edit or compile anything. Show the three most important findings and the evidence for each.”**

## MCPB for desktop clients

The [Windows MCPB release asset](https://github.com/Contextary/Hammer-MCP-Plugins/releases/latest) packages a dependency-free Node stdio bridge, verified full-app setup helpers, logo and notices for compatible desktop hosts. Install the full Hammer MCP Ultimate application before enabling the MCPB connection; connecting never runs an installer. This format is separate from the Agent Plugin skills. See [MCPB setup and requirements](docs/mcpb.md).

## Supported execution

- Local Windows ChatGPT Work/Codex, Codex CLI and Claude Code, on the PC running the supported editor.
- Garry's Mod Hammer and supported GMod Hammer++ builds; this is not general Source 2 or GoldSrc support.
- The plugin uses the installed CLI over stdio. The app also offers authenticated HTTP configuration for supported clients.
- Cloud/web/mobile execution cannot launch or access your local editor through this package. Opening a cloud chat in a desktop app does not make it local.

These are installable **repository marketplaces**, not claims of acceptance into OpenAI's or Anthropic's curated directories. The Windows MCPB is separately published in the official MCP Registry as `io.github.Contextary/hammer-mcp-ultimate`. See [directory information](docs/directory-listing.md) for precise submission status.

## Downloads and verification

Each plugin release provides a standalone plugin ZIP, an extract-and-use marketplace ZIP, a press kit and a `SHA256SUMS.txt` file. Download through this repository's HTTPS [release page](https://github.com/Contextary/Hammer-MCP-Plugins/releases), then compare the archive's SHA-256 with the published checksum before extracting it:

```powershell
Get-FileHash .\hammer-mcp-ultimate-plugin-v0.3.0-marketplace.zip -Algorithm SHA256
```

Plugin versions are independent of Windows application versions. Plugin v0.3.0 does not mean the desktop app is v0.3.0.

## Feedback and licensing

For plugin setup bugs, [open an issue](https://github.com/Contextary/Hammer-MCP-Plugins/issues) with your client/plugin version and the output of `scripts/doctor.ps1 -Json` from the plugin directory. The diagnostic omits account data and personal paths. Do not post tokens, license keys, private maps or account screenshots. For account or license help, use [Contextary](https://contextary.dev).

[License](LICENSE) · [Third-party notices](THIRD-PARTY-NOTICES.md). Hammer MCP Ultimate is not affiliated with Valve, OpenAI or Anthropic.
