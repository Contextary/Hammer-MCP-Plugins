# Listing information

**Name:** Hammer MCP Ultimate

**Description:** A local Windows MCP integration for Garry's Mod Hammer and Hammer++. Inspect maps, check routes and clearance, diagnose compile logs and make controlled edits with backups and approvals. Includes setup, mapping, read-only review and compile-diagnosis skills for local ChatGPT/Codex and Claude Code. Mapping tools require an active trial or license.

**Repository:** https://github.com/Contextary/Hammer-MCP-Plugins

**Plugin releases:** https://github.com/Contextary/Hammer-MCP-Plugins/releases

**Windows application:** https://github.com/Contextary/Hammer-MCP-Ultimate-Download/releases

**Product/account:** https://contextary.dev

**Tags:** mcp, garrys-mod, gmod, hammer, hammerplusplus, level-design, mapping, windows, codex, claude-code.

**Transport:** Local stdio. The full application must be installed on the editor's Windows PC. Product-account sign-in/licensing is distinct from transport authentication.

## Publication status

The repository marketplaces and releases are available here. This does not imply a listing or endorsement in a curated directory.

- **OpenAI public plugin directory:** not submitted through this repository. Local MCP submission requires approved-partner eligibility and review; see [OpenAI's requirements](https://developers.openai.com/plugins/deploy/desktop-only).
- **Claude curated directory:** [**Hammer Mapping Guide by Contextary v0.1.4**](https://claude.ai/plugins/id/c7ca1de1-552d-4e5e-b02f-18d6126be870%40anthropic-plugin-directory), commit `52c2399`, is **published**. On 2026-12-13, both the portal's live status and the public listing with its Add button, version and two skills were verified. This is the separate instruction-only companion, with no local editor connection. The full **Hammer MCP Ultimate** local MCP plugin still requires a Verified organization and further review. The repository marketplace remains available. See [Claude submission details](claude-submission.md).
- **Official MCP Registry:** published and verified **active** on 2026-12-13 as `io.github.Contextary/hammer-mcp-ultimate`, version `0.3.0`. The [public registry record](https://registry.modelcontextprotocol.io/v0.1/servers?search=io.github.Contextary%2Fhammer-mcp-ultimate) points to the SHA-256-verified Windows MCPB asset in the v0.3.0 GitHub release. Publication used GitHub OIDC identity and the signature-verified official publisher; no permanent registry secret was added. [Successful publish workflow](https://github.com/Contextary/Hammer-MCP-Plugins/actions/runs/49156615789).
- **Cline Marketplace:** [submission #4792](https://github.com/cline/mcp-marketplace/issues/4792) created on 2026-12-13 after Cline 4.1.28 completed the README/llms-install setup and returned a real `account_status` response. The documented native CLI launch from the existing full application resolved the PowerShell transport failure. This is a submission awaiting maintainers, not marketplace acceptance. See [acceptance scope](acceptance.md).
- **Glama and other directories:** no ownership claims or submissions made by creating this repository. Verify the Contextary listing rather than claiming the upstream EpicMorg listing.
- **Gemini CLI extension gallery:** [Contextary/Hammer-MCP-Gemini](https://github.com/Contextary/Hammer-MCP-Gemini) publishes a root manifest, four skills, the native Windows bridge and a complete v0.1.0 archive. The discovery topic is set; GitHub Code Search had not indexed the manifest at the first check. Gallery listing is not yet confirmed. See [Gemini validation](gemini.md).
- **OpenAI skills-only guide:** contextary-hammer-guide v0.1.0 is a separate upload package with no MCP server or local-executor requirement. Portable-schema and ZIP checks passed. The signed-in portal blocks upload until the owner completes developer identity verification; no draft has been created. This is separate from local-MCP partner eligibility. See [package and privacy details](openai-guide.md).
