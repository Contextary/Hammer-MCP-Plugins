# Distribution acceptance checks

Checked 2026-12-13 for plugin/MCPB v0.3.0.

- Official MCPB CLI 2.1.2: schema and packaged icon validation passed on the unpacked release candidate.
- Official MCP Registry publisher v1.8.27: registry manifest schema/semantic validation passed against the official registry.
- Node bridge tests: unsupported platforms fail without spawning; fixed Windows PowerShell path and separate argv; inherited MCP transport; no shell interpolation; hidden helper process; exit-code/error propagation; no environment/path data copied into generic errors.
- Live **packaged MCPB** on Windows with an already-installed full application: `initialize`, `tools/list` (69 tools) and `account_status` succeeded through Node → Windows PowerShell → installed CLI stdio. No installation/upgrade, sign-in or map change was performed. Account contents were not included in the test report.
- Claude Code compatibility manifests and marketplace passed strict validation. This is packaging validation, not a claim that the curated Claude directory accepted the submission.

The official registry publish workflow succeeded and a separate public API query confirmed the record active at v0.3.0 with the correct MCPB release URL and hash.

These checks do not certify every editor/build, in-game map behavior, clean-machine installation, Claude Desktop extension installation or Cline's agent-guided setup. Cline 4.1.28 is now installed and the folder was trusted by the user; its account/provider setup is pending before the required README/llms-install agent setup test. Do not check that requirement based only on the generic MCP handshake above.
