# Distribution acceptance checks

## Plugin v0.4.0

Checked 2026-12-29. The mapping, map review and compile guides now describe app version 1.6.0. Scripts, launcher and bridge are unchanged from v0.3.0.

- Every tool named in the guides exists in the tool list of app version 1.6.0.
- Distribution validation, setup, launcher, archive and Node bridge tests passed.
- Not repeated: the live MCPB check against an installed full application. The official MCP Registry entry stays at v0.3.0.

## Plugin v0.3.0

Checked 2026-12-13 for plugin/MCPB v0.3.0.

- Official MCPB CLI 2.1.2: schema and packaged icon validation passed on the unpacked release candidate.
- Official MCP Registry publisher v1.8.27: registry manifest schema/semantic validation passed against the official registry.
- Node bridge tests: unsupported platforms fail without spawning; fixed Windows PowerShell path and separate argv; inherited MCP transport; no shell interpolation; hidden helper process; exit-code/error propagation; no environment/path data copied into generic errors.
- Live **packaged MCPB** on Windows with an already-installed full application: `initialize`, `tools/list` (69 tools) and `account_status` succeeded through Node → Windows PowerShell → installed CLI stdio. No installation/upgrade, sign-in or map change was performed. Account contents were not included in the test report.
- Claude Code compatibility manifests and marketplace passed strict validation. This is packaging validation, not a claim that the curated Claude directory accepted the submission.

The official registry publish workflow succeeded and a separate public API query confirmed the record active at v0.3.0 with the correct MCPB release URL and hash.

- **Cline 4.1.28 agent-guided setup passed** on Windows using the public README/llms-install guidance and an existing full application. Cline read the instructions, configured its own `cline_mcp_settings.json`, and called `account_status` through its MCP client; the actual response card was inspected. The initial PowerShell launch closed before the handshake in Cline's restricted environment. The documented native CLI alternative connected successfully and Cline refreshed its tool list. The native CLI remains part of the full registered desktop/native installation; no standalone CLI download, product installation/upgrade, sign-in or map change was used to obtain this result. The Hammer entry retains `autoApprove: []`.
- **Claude directory portal:** the separate instruction-only Hammer Mapping Guide passed all seven source checks with warnings at public commit `45eea78`. Its saved draft is distinct from the full local MCP integration, which the portal blocks for an organization without Verified status. Passing source checks is not directory acceptance.

These checks do not certify every editor/build, in-game map behavior, clean-machine installation or Claude Desktop extension installation. The Cline test verifies agent setup, connection and the read-only account call; it does not certify every mapping tool. Private account contents and local task logs are not published as evidence.
