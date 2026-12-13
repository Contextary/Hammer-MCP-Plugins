# Community directory submissions

Checked 2026-12-13. Publisher: **Contextary**. Review contact: **inbox@contextary.dev**. Submitted does not mean approved or published.

## Confirmed receipts

- **MCPServers.org:** free submission for **Hammer MCP Ultimate by Contextary**. Confirmation: successful submission, review within two weeks, email on approval. Supplied public integration repository, development category, Official MCP Registry name and local-only description. Remote connection unchecked. No listing URL supplied yet.
- **MCPSERVER.CC:** **Hammer MCP Ultimate by Contextary**. Confirmation: “Submission received. Thank you — we will review it shortly.” Supplied the public repository, local Windows transport, supported Hammer editors, commercial/full-app requirements and review contact. No listing URL supplied yet.
- **Cline:** [issue #4792](https://github.com/cline/mcp-marketplace/issues/4792) remains open. Latest check found one comment, our existing review evidence, and no maintainer reply. No duplicate issue or repeated follow-up posted.

## GitHub submissions to lists with commercial entries

- **Collabnix:** [PR #657](https://github.com/collabnix/awesome-mcp-lists/pull/657), **ready for review** (no longer a draft). Adds one row, number 34, at the end of the first Development Tools table. The [existing table](https://github.com/collabnix/awesome-mcp-lists#development-tools) already lists **Zeptap**, a paid local Mac app with a first-hour trial, and other commercial services. The [contribution rules](https://github.com/collabnix/awesome-mcp-lists/blob/main/CONTRIBUTING.md) allow a documented install path and do not require Docker. Hammer's row and PR explicitly disclose Windows, the complete proprietary application, user sign-in and the trial/license requirement. CLI submission and a one-row comparison were verified; no checks were reported at the first check. Inclusion is not approved.
- **TensorBlock:** [server listing request #9559](https://github.com/TensorBlock/awesome-mcp-servers/issues/9559), **open**. Followed its Add MCP server template; requested Gaming because the form's category choices omit Gaming. The [Gaming category](https://github.com/TensorBlock/awesome-mcp-servers/blob/main/docs/gaming.md) already lists **ZeroMind** and **Sudokumax** as proprietary hosted services. The request accurately distinguishes Hammer's local stdio transport from product account/licensing, links the full-app setup and acceptance evidence, and asks for consideration under Contextary. No maintainer response or automated PR was present at the first check.

- **AI Anytime:** [PR #1113](https://github.com/AIAnytime/Awesome-MCP-Servers/pull/1113), **ready for review**, from `Contextary/awesome-mcp-servers-aianytime`. Its directory already lists **Buddy.Works**, explicitly paid after a trial, alongside local stdio tools. Followed [contribution instructions](https://github.com/AIAnytime/Awesome-MCP-Servers/blob/main/CONTRIBUTING.md): added `servers/hammer-mcp-ultimate.json` under `developer-tools` and regenerated the README through the upstream shared renderer. Upstream lint passed: 857 entries, no errors, ten pre-existing missing-endpoint warnings for unrelated remote entries. Verified the final PR changes only that JSON and one README line. Hammer is correctly local `stdio`, with no hosted endpoint and explicit proprietary/full-app/sign-in/trial-license requirements. No approval yet.
- **BrethofAI:** [listing request #187](https://github.com/BrethofAI/awesome-mcp-servers/issues/187), **open**, requests Design & Creative or Specialised / Vertical placement. Its [README](https://github.com/BrethofAI/awesome-mcp-servers#contributing) asks authors to open an issue and disclose authorship; existing listings include paid, closed-source **CurlShot** and **Synci**. The request names Contextary, distinguishes integration distribution from proprietary application source, documents the native local stdio launch and full-app requirements, and links acceptance evidence. No response or approval at the first check.

These were created with the authenticated GitHub CLI after searching for duplicate names/URLs and reading the current contribution instructions. On the owner's instruction, Collabnix PR #657 was marked **ready for review** and its `isDraft: false` status verified. AI Anytime PR #1113 was subsequently marked **ready for review** on the owner's instruction, with `isDraft: false` verified. No payment, license bypass or proprietary application source publication was involved. Review contact: `inbox@contextary.dev`.

## Prepared community-list contribution

The [Contextary fork branch](https://github.com/Contextary/awesome-mcp-servers/tree/codex/add-hammer-mcp-ultimate) contains one Gaming entry. [Compare the change](https://github.com/appcypher/awesome-mcp-servers/compare/main...Contextary:awesome-mcp-servers:codex/add-hammer-mcp-ultimate).

PR creation previously failed: the GitHub connector returned permission denied, the authenticated CLI's GraphQL request denied CreatePullRequest, and the REST request returned 404. Follow-up repository metadata now confirms that **appcypher/awesome-mcp-servers is archived**, with issues disabled. **No PR exists.** The fork branch is retained as prepared material, but this is no longer an active submission target; do not retry unless the upstream repository reopens. The failed request was not evidence that the CLI generally cannot create PRs.

Target: `appcypher/awesome-mcp-servers`, base `main`, head `Contextary:codex/add-hammer-mcp-ultimate`.

Title: **Add Hammer MCP Ultimate by Contextary**

Suggested PR description:

> Adds Hammer MCP Ultimate by Contextary to Gaming, linking the public integration and distribution repository.
>
> Hammer connects local Windows MCP clients to Garry's Mod Hammer and Hammer++ for map inspection, route and clearance checks, compile diagnosis, and controlled edits with backups and approvals. The entry explicitly states that mapping tools require the complete commercial application and an active trial or license. Application source is not published; the linked repository contains integration packaging, setup instructions and verified release downloads. There is no hosted endpoint.
>
> Validation: searched existing issues/PRs for Hammer (no duplicates), checked the contribution guidelines and Gaming section, and inspected the comparison: one README entry plus spacing. The official MCP Registry entry is `io.github.Contextary/hammer-mcp-ultimate` v0.3.0. Cline setup validation returned a real `account_status` response; the scope is documented in the repository's acceptance notes.
>
> Submitted by the maintainer for Contextary. Directory inclusion is not yet approved.

## Other routes

[Publication status](directory-listing.md) records current restrictions and costs. Do not pay for listings, mislabel proprietary application source as open source, or publish a local endpoint as a cloud-accessible connector. OpenAI remains paused for owner identity verification; its prepared package is unchanged.
