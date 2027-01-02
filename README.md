# Hammer MCP Ultimate plugins

<img src="plugins/hammer-mcp-ultimate/assets/logo.png" alt="Hammer MCP Ultimate" width="96" />

Connect local AI assistants to **Garry's Mod Hammer and Hammer++ on Windows**. Inspect maps, review routes and clearance, diagnose compile problems, and make controlled edits with backups and approvals.

[Product and account](https://contextary.dev) · [Plugin downloads](https://github.com/Contextary/Hammer-MCP-Plugins/releases) · [MCP Registry](https://registry.modelcontextprotocol.io/v0.1/servers?search=io.github.Contextary%2Fhammer-mcp-ultimate) · [Full Windows application](https://github.com/Contextary/Hammer-MCP-Ultimate-Download/releases) · [Installation guide](INSTALL.md)

This is the public distribution repository for Contextary's plugin packages, marketplace catalogs and setup helpers. The application/server source is not included. **Commercial software: mapping tools require an active Hammer MCP Ultimate trial or license.**

<p align="center">
  <a href="https://github.com/Contextary/Hammer-MCP-Plugins#install-with-codex"><img src="https://img.shields.io/badge/Codex-local%20plugin-10a37f" alt="Codex local plugin"></a>
  <a href="https://github.com/Contextary/Hammer-MCP-Plugins#install-with-codex"><img src="https://img.shields.io/badge/ChatGPT-local%20workspace-10a37f" alt="ChatGPT local workspace integration"></a>
  <a href="https://github.com/Contextary/Hammer-MCP-Plugins#install-with-claude-code"><img src="https://img.shields.io/badge/Claude%20Code-plugin-d97757" alt="Claude Code plugin"></a>
  <a href="https://github.com/Contextary/Hammer-MCP-Plugins/blob/main/llms-install.md#cline-specific-configuration"><img src="https://img.shields.io/badge/Cline-setup%20tested-22c55e" alt="Cline setup tested"></a>
  <a href="https://registry.modelcontextprotocol.io/v0.1/servers?search=io.github.Contextary%2Fhammer-mcp-ultimate"><img src="https://img.shields.io/badge/MCP%20Registry-active-22c55e" alt="Official MCP Registry active"></a>
  <a href="https://github.com/Contextary/Hammer-MCP-Plugins/blob/main/docs/mcpb.md"><img src="https://img.shields.io/badge/MCPB-Windows%20bundle-0078d6" alt="Windows MCPB desktop bundle"></a>
  <a href="https://claude.ai/plugins/id/c7ca1de1-552d-4e5e-b02f-18d6126be870%40anthropic-plugin-directory"><img src="https://img.shields.io/badge/Claude%20skills-published-22c55e" alt="Claude skills guide published"></a>
  <a href="https://github.com/cline/mcp-marketplace/issues/4792"><img src="https://img.shields.io/badge/Cline%20Marketplace-submitted-eab308" alt="Cline Marketplace submission pending"></a>
  <a href="https://github.com/Contextary/Hammer-MCP-Gemini"><img src="https://img.shields.io/badge/Gemini%20CLI-extension%20available-4285f4" alt="Gemini CLI extension available"></a>
  <a href="https://github.com/Contextary/Hammer-MCP-Plugins/blob/main/docs/openai-guide.md"><img src="https://img.shields.io/badge/OpenAI%20guide-package%20ready-eab308" alt="OpenAI skills guide package ready, not directory approved"></a>
</p>

[![Indexed on TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-contextary-hammer-mcp-plugins-65a207e1/badge.svg)](https://www.tensorblock.co/mcp/servers/github-contextary-hammer-mcp-plugins-65a207e1)

## Integrations & marketplaces

**New directory submissions:** MCPServers.org and MCPSERVER.CC have confirmed receipt for review under **Contextary**. Cline remains awaiting maintainers. These are pending submissions; public listing links will be added after approval. [Directory status and next steps](docs/community-submissions.md).

**Community lists with commercial entries:** [Collabnix PR #657](https://github.com/collabnix/awesome-mcp-lists/pull/657) is ready for review; [TensorBlock request #9559](https://github.com/TensorBlock/awesome-mcp-servers/issues/9559) is open. Both disclose the full commercial application and trial/license requirements. Neither is an approved listing. Also submitted: [AI Anytime PR #1113](https://github.com/AIAnytime/Awesome-MCP-Servers/pull/1113) (ready for review) and [BrethofAI request #187](https://github.com/BrethofAI/awesome-mcp-servers/issues/187) (open).

**Choose your AI client.** Full MCP connections provide map inspection, brush/entity editing, route and clearance checks, content discovery, and compile diagnostics, with backups and approvals. The local plugin adds four guided workflows: full-app setup, mapping, read-only review and compile-log diagnosis.

| Integration | Features | Setup & availability |
| --- | --- | --- |
| **Codex desktop / CLI** | Local MCP tools, four skills and verified silent full-app setup. | [Install the repository plugin](https://github.com/Contextary/Hammer-MCP-Plugins#install-with-codex). |
| **ChatGPT local Work/Codex** | The same local plugin, skills and setup flow in supported Windows workspaces. | [Local workspace setup](https://github.com/Contextary/Hammer-MCP-Plugins#install-with-codex); client availability and workspace policy apply. |
| **Claude Code** | Local MCP tools, setup skill, mapping reviews and compile guidance. | [Install the repository plugin](https://github.com/Contextary/Hammer-MCP-Plugins#install-with-claude-code). The full MCP plugin is not listed in Claude's curated directory. |
| **Cline** | Native stdio connection to the full app; agent-guided setup and a real `account_status` call tested. | [Cline setup](https://github.com/Contextary/Hammer-MCP-Plugins/blob/main/llms-install.md#cline-specific-configuration) · [Marketplace submission #4792](https://github.com/cline/mcp-marketplace/issues/4792), awaiting maintainers. |
| **Claude Desktop / compatible MCPB hosts** | Packaged Node stdio bridge and setup helpers; connects to the already-installed full Windows app. | [Windows MCPB instructions](https://github.com/Contextary/Hammer-MCP-Plugins/blob/main/docs/mcpb.md) · [Download v0.3.0](https://github.com/Contextary/Hammer-MCP-Plugins/releases/tag/v0.3.0). |
| **Hammer Mapping Guide by Contextary** | Two instruction-only skills: review supplied mapping material and explain supplied compile logs. No live editor access. | [Install from the Claude Directory](https://claude.ai/plugins/id/c7ca1de1-552d-4e5e-b02f-18d6126be870%40anthropic-plugin-directory) · [Repository marketplace](https://github.com/Contextary/Hammer-MCP-Plugins#instruction-only-mapping-companion). **v0.1.4 live**. |
| **Cursor · VS Code / Copilot · Windsurf · OpenCode** | Direct MCP tool access through app-generated local HTTP configuration. Plugin skills are a separate package. | In the full app, open **Clients** and copy the matching configuration. [Setup documentation](https://contextary.dev/?view=docs). |
| **Gemini CLI extension** | Native local stdio bridge, four skills and verified full-app setup. | [Install the Contextary extension](https://github.com/Contextary/Hammer-MCP-Gemini) · [Windows release](https://github.com/Contextary/Hammer-MCP-Gemini/releases/tag/v0.1.0). Gallery discovery requested; listing not yet confirmed. |
| **Antigravity** | App-provided local HTTP configuration for direct MCP tools. | In the full app, open **Clients** and copy the matching configuration. [Setup documentation](https://contextary.dev/?view=docs). |
| **Other local MCP clients** | Standard stdio or authenticated Streamable HTTP; use the installed server and app-generated settings. | [Connection guide](https://github.com/Contextary/Hammer-MCP-Plugins/blob/main/INSTALL.md). |

**Find the packages:** [Plugin marketplace & source](https://github.com/Contextary/Hammer-MCP-Plugins) · [Plugin downloads](https://github.com/Contextary/Hammer-MCP-Plugins/releases) · [Official MCP Registry record](https://registry.modelcontextprotocol.io/v0.1/servers?search=io.github.Contextary%2Fhammer-mcp-ultimate) · [Windows application](https://github.com/Contextary/Hammer-MCP-Ultimate-Download/releases/latest) · [Tool catalog](https://contextary.dev/?view=tools).

Full editor connections run locally on the editor's Windows PC and require the complete application, user sign-in and an active trial/license for mapping tools. Web/mobile/cloud chats cannot reach the local editor through these packages. The instruction-only guide works with material supplied in chat. Built-in client configuration, tested setup and curated-directory approval are separate statuses; see the [acceptance report](https://github.com/Contextary/Hammer-MCP-Plugins/blob/main/docs/acceptance.md) and [publication status](https://github.com/Contextary/Hammer-MCP-Plugins/blob/main/docs/directory-listing.md).

## Install with Codex

```powershell
codex plugin marketplace add Contextary/Hammer-MCP-Plugins
codex plugin add hammer-mcp-ultimate@contextary-hammer
```

Start a new **local Windows** session and run the **hammer-setup** onboarding skill. In ChatGPT desktop, you can instead open an extracted [marketplace bundle](https://github.com/Contextary/Hammer-MCP-Plugins/releases/latest) as a local project, restart the app, and find **Contextary Hammer MCP** in Plugins. Client availability and workspace policy apply.

## Install with Claude Code

For the new Gemini CLI extension, see [Gemini setup](#install-with-gemini-cli). For the separate instruction-only OpenAI package, see [OpenAI guide submission](docs/openai-guide.md); it is prepared, not directory approved.

```powershell
claude plugin marketplace add Contextary/Hammer-MCP-Plugins
claude plugin install hammer-mcp-ultimate@contextary-hammer
```

Start a new local session and invoke `/hammer-mcp-ultimate:hammer-setup`. This package configures Claude Code, not Claude Desktop.

## Install with Gemini CLI

```text
gemini extensions install https://github.com/Contextary/Hammer-MCP-Gemini
```

Restart the session and ask Gemini to use **hammer-setup**. The dedicated Windows extension supplies the native MCP bridge and four skills. Its [complete release archive](https://github.com/Contextary/Hammer-MCP-Gemini/releases/tag/v0.1.0) is independent of the MCPB/plugin ZIPs here. [Validation and gallery-discovery status](docs/gemini.md).

## OpenAI skills-only guide

The separate **Hammer Guide by Contextary** package reviews supplied material without a live editor connection. It is available for local repository installation as `contextary-hammer-guide@contextary-hammer`. An upload ZIP with publisher metadata, icons, privacy information and reviewer scenarios is prepared for the OpenAI portal; identity verification, review and publication are still required. [Submission package details](docs/openai-guide.md).

## Cline

Use [the Cline-specific installation guidance](llms-install.md#cline-specific-configuration) to configure the **installed full application's native CLI** with `--stdio --auto` in Cline's own `cline_mcp_settings.json`. This is the tested Cline launch path. The guide covers verified full-app setup, registered/custom installation paths, connection and an actual `account_status` call. Preserve other servers and approvals; keep this entry out of VS Code's separate MCP settings. [Marketplace submission #4792](https://github.com/cline/mcp-marketplace/issues/4792) is awaiting maintainers.

## Instruction-only mapping companion

**Hammer Mapping Guide by Contextary** is a separate skills-only plugin for reviewing mapping material and compile logs supplied in chat. It does not install or connect the local editor tools. Install `hammer-mapping-guide@contextary-hammer` from this repository marketplace; see its [README](plugins/hammer-mapping-guide/README.md). Curated-directory review is separate from repository availability.

**Now live:** [Hammer Mapping Guide by Contextary in the Claude Directory](https://claude.ai/plugins/id/c7ca1de1-552d-4e5e-b02f-18d6126be870%40anthropic-plugin-directory), version **0.1.4**. You can add the skills there, or use the repository commands below.

```powershell
claude plugin marketplace add Contextary/Hammer-MCP-Plugins
claude plugin install hammer-mapping-guide@contextary-hammer
```

Use `/hammer-mapping-guide:mapping-review` or `/hammer-mapping-guide:compile-log-guide` in a new chat. This companion works on supplied material; the full desktop app and mapping entitlement are needed only for the separate live editor integration.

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

The full MCP plugin is available through these **repository marketplaces**, separately from curated-directory review. The [instruction-only Claude guide v0.1.4](https://claude.ai/plugins/id/c7ca1de1-552d-4e5e-b02f-18d6126be870%40anthropic-plugin-directory) is published in the Claude Directory; the full local MCP plugin still requires a Verified organization for Claude directory submission. The Windows MCPB is published in the official MCP Registry as `io.github.Contextary/hammer-mcp-ultimate`. See [directory information](docs/directory-listing.md) for precise submission status.

## Downloads and verification

Each plugin release provides a standalone plugin ZIP, an extract-and-use marketplace ZIP, a press kit and a `SHA256SUMS.txt` file. Download through this repository's HTTPS [release page](https://github.com/Contextary/Hammer-MCP-Plugins/releases), then compare the archive's SHA-256 with the published checksum before extracting it:

```powershell
Get-FileHash .\hammer-mcp-ultimate-plugin-v0.4.0-marketplace.zip -Algorithm SHA256
```

Plugin versions are independent of Windows application versions. Plugin v0.4.0 does not mean the desktop app is v0.4.0. The guides in plugin v0.4.0 describe the tools of app version 1.6.0 or newer; with an older app, update it first.

## Feedback and licensing

For plugin setup bugs, [open an issue](https://github.com/Contextary/Hammer-MCP-Plugins/issues) with your client/plugin version and the output of `scripts/doctor.ps1 -Json` from the plugin directory. The diagnostic omits account data and personal paths. Do not post tokens, license keys, private maps or account screenshots. For account or license help, use [Contextary](https://contextary.dev).

[License](LICENSE) · [Third-party notices](THIRD-PARTY-NOTICES.md). Hammer MCP Ultimate is not affiliated with Valve, OpenAI or Anthropic.
