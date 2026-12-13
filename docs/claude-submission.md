# Claude directory submission packet

**Current outcome, 2026-12-13:** the instruction-only [**Hammer Mapping Guide by Contextary v0.1.4**](https://claude.ai/plugins/id/c7ca1de1-552d-4e5e-b02f-18d6126be870%40anthropic-plugin-directory) (`52c2399`) is **published**. The portal reports it live, and its public Directory page shows the Add button, both skills and version v0.1.4. The full local MCP integration below is a different package and still requires a Verified organization.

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

**Portal check, 2026-12-13:** the signed-in submission validator blocks the full plugin because local MCP servers and executable files require a Verified organization. Additional scan findings require review even after verification. The repository marketplace remains available; this is not curated-directory acceptance.

## Separate instruction-only companion

**Hammer Mapping Guide v0.1.0**, path `plugins/hammer-mapping-guide`, supplies two real skills for reviewing user-supplied mapping material and compile logs. It declares no MCP servers, hooks or executable commands and does not provide editor access. Its source passed all seven portal checks with warnings at commit `45eea78`. Its privacy disclosure describes the instruction-only scope, separate from the commercial desktop application.

Submitted on 2026-12-13 after the owner explicitly approved the Directory Terms and Policy. The portal confirmed "Plugin zur Überprüfung eingereicht" and showed publisher Contextary, version v0.1.0 queued for a security scan, with nothing published yet. The tracked branch is `main`; the scan reads its latest commit. Submission is not directory acceptance or publication. Check the signed-in submission portal for review results.

The first security scan passed, but the automatic directory policy check refused the initial name because the maker was not clear. Version 0.1.1 explicitly uses **Hammer Mapping Guide by Contextary** as its display name, following the review's instruction to include the author. The package ID and installation command remain `hammer-mapping-guide`; the ID is descriptive and is not the brand alone.

The portal fetched v0.1.1 at `e80d293`, marked the earlier naming finding fixed and passed the security scan. Its directory policy check then refused the optional image with "Images or fonts that can't be checked". Version 0.1.2 removes the optional PNG and its portable-manifest references; the companion now contains only text files. The full MCP integration and Cline submission logo are separate and unchanged. Directory acceptance still requires a successful policy result.

Subsequent policy checks flagged installation wording and web addresses. Version 0.1.3 removed installation guidance and desktop-only dependency listings from the companion, retaining its two skills and the required MIT/copyright notices. Version 0.1.4 also removed optional manifest URLs. The portal then approved v0.1.4 at `52c2399`, and the version was subsequently published. An appeal was drafted but not sent because approval resolved the refusal. Instructions and product links remain in the parent marketplace README, outside the instruction-only package.
