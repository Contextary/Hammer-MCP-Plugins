# Cline Marketplace submission packet — awaiting Cline setup test

## GitHub Repository URL

https://github.com/Contextary/Hammer-MCP-Plugins

## Logo Image

The repository includes the product logo at `plugins/hammer-mcp-ultimate/assets/logo.png`. Prepare/verify the required 400×400 PNG for Cline's form before submission. The MCPB uses the existing product asset; that alone is not evidence that the Cline-specific image requirement is met.

## Installation Testing

- [ ] I have tested that Cline can successfully set up this server using only the README.md and/or llms-install.md file.
- [ ] The server is stable and ready for public use under Cline's expected installation path.

Do not mark these complete without the actual Cline test. Generic live MCPB transport checks passed, but Cline was not installed in the inspected VS Code profile. No product installation/upgrade was performed merely for testing.

## Additional Information

Hammer MCP Ultimate is a local Windows MCP integration for Garry's Mod Hammer and Hammer++. It gives mappers map inspection, route/clearance/content checks, compile-log diagnosis and controlled edits with backups and approvals. The public distribution repository provides `README.md`, `llms-install.md`, verified full-application silent setup helpers and stdio launch configuration.

The full desktop application must run on the same Windows PC as the supported editor. Mapping tools require an active trial or license; the user completes sign-in and activation. This is commercial software, not an open-source server or hosted endpoint. App source is not included in the distribution repository.

Read-only live packaged transport checks passed for initialize, discovery and account_status; see [acceptance checks](acceptance.md). The Cline-specific agent-guided installation test above remains a prerequisite before using the [official submission form](https://github.com/cline/mcp-marketplace/issues/new?template=mcp-server-submission.yml).
