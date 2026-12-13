# Cline Marketplace submission packet

Submitted 2026-12-13: [cline/mcp-marketplace#4792](https://github.com/cline/mcp-marketplace/issues/4792). Awaiting marketplace maintainers; no acceptance or listing is claimed. The issue is open. The repository does not currently expose the template's `server-submission` label to contributors, so no label was applied; no maintainer permissions were assumed.

## GitHub Repository URL

https://github.com/Contextary/Hammer-MCP-Plugins

## Logo Image

https://raw.githubusercontent.com/Contextary/Hammer-MCP-Plugins/main/assets/cline-icon-400.png

This is the product logo prepared as a 400×400 PNG for Cline's form; the dimensions were verified locally.

## Installation Testing

- [x] I have tested that Cline can successfully set up this server using only the README.md and/or llms-install.md file.
- [x] The server is stable and ready for public use.

Cline 4.1.28 completed the agent-guided setup on Windows using an already-installed full application. Cline configured its own MCP settings using the documented native CLI alternative after the PowerShell transport closed, then called `account_status` through its MCP client. The actual successful response was inspected. The tool approval list stayed empty. No Hammer product installation/upgrade, sign-in or map changes were performed for this test. See [acceptance checks](acceptance.md) for the precise scope and limits.

## Additional Information

### Reviewer quick path

1. Read the root README and `llms-install.md` Cline section. The recommended Cline command is the native CLI from the complete registered installation, with separate `--stdio`, `--auto` arguments. The known PowerShell failure is explained as troubleshooting, not the default path.
2. Reuse an existing full installation; only run the verified full-app setup helper when installation is actually requested. Preserve normal Cline approvals, product sign-in and licensing.
3. Add the entry to Cline's active MCP settings, allow discovery to finish, then call `account_status` through Cline. That is the previously completed acceptance check, not a new clean-machine or full map-workflow certification.
4. Keep commercial licensing and local Windows requirements visible in the listing. The 400px logo above is the Cline icon; it is separate from the instruction-only Claude guide.

The MCP Marketplace repository accepts issues and lets maintainers add approved servers to its catalog; it does not contain a contributor-editable server catalog or a documented self-publication step. No catalog PR or second submission is needed. A concrete review update can be added to the existing issue.

Hammer MCP Ultimate is a local Windows MCP integration for Garry's Mod Hammer and Hammer++. It gives mappers map inspection, route/clearance/content checks, compile-log diagnosis and controlled edits with backups and approvals. The public distribution repository provides `README.md`, `llms-install.md`, verified full-application silent setup helpers and stdio launch configuration.

The full desktop application must run on the same Windows PC as the supported editor. Mapping tools require an active trial or license; the user completes sign-in and activation. This is commercial software, not an open-source server or hosted endpoint. App source is not included in the distribution repository.

Read-only live packaged transport checks also passed for initialize, discovery (69 tools) and account_status. The [official submission form](https://github.com/cline/mcp-marketplace/issues/new?template=mcp-server-submission.yml) is separate from marketplace acceptance.
