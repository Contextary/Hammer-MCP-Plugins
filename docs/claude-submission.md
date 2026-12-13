# Claude directory submission packet

**Plugin:** Hammer MCP Ultimate

**Repository:** https://github.com/Contextary/Hammer-MCP-Plugins

**Plugin path:** plugins/hammer-mcp-ultimate

**Marketplace:** .claude-plugin/marketplace.json

**Install:** `claude plugin marketplace add Contextary/Hammer-MCP-Plugins`, then `claude plugin install hammer-mcp-ultimate@contextary-hammer`.

**Short description:** Inspect and edit Garry's Mod maps in local Windows Hammer/Hammer++, with setup, read-only reviews and compile diagnosis.

**Requirements:** Local Windows execution on the editor PC, a supported GMod Hammer/Hammer++ build, full Hammer MCP Ultimate desktop application, active trial/license for mapping tools. This is commercial software; it does not support cloud editor access or general Source 2 editing.

**Onboarding:** `/hammer-mcp-ultimate:hammer-setup` runs a local diagnostic, reuses existing full installations or invokes the verified full-app silent installer after setup is requested, then guides user-completed sign-in and editor attachment. No automatic license activation or approval bypass.

**Security/data:** The plugin launches local stdio; no fixed bearer token or API key is in the package. Settings and account state remain in the installed app's existing user-data folders. The Node MCPB bridge is a separate desktop bundle format. Privacy: https://contextary.dev/?view=privacy.

**Validation:** See [acceptance checks](acceptance.md) for what was actually tested and what remains unverified. No directory acceptance is claimed by this packet.

**Portal:** https://claude.ai/directory/manage. The portal required an authenticated Claude account when checked on 2026-12-13. A signed-in, eligible account is required to complete the form and review any developer terms.
