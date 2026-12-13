# OpenAI skills-only guide submission

Package: **Hammer Guide by Contextary**, ID contextary-hammer-guide, version 0.1.0.

[Download the upload ZIP and SHA-256](https://github.com/Contextary/Hammer-MCP-Plugins/releases/tag/openai-guide-v0.1.0). This release is an upload artifact, not an OpenAI Directory approval.

The separate plugins/contextary-hammer-guide directory provides a portable root manifest, two skills, the publisher's logo, privacy/support/terms links, and positive/negative reviewer scenarios. It contains no MCP server, hooks, scripts or local executor requirement. The published Claude package remains unchanged; its approval does not transfer to OpenAI.

Build the upload ZIP with:

```powershell
powershell.exe -NoProfile -File scripts/build-openai-guide.ps1
```

The ZIP has plugin.json at its root and an explicit file allowlist. Its adjacent SHA-256 file verifies the upload artifact. The approved local-MCP partner route is separate from this skills-only submission. Do not upload the full editor plugin through this guide's identity.

## Review scope

Positive cases cover a leak followed by a missing portal-file message, supplied TTT layout notes and insufficient readiness evidence. Negative cases cover unsupported live map deletion and requests to collect credentials or activate a license. The guide should give evidence-based explanations and manual next checks, without claiming that it inspected, edited, compiled or playtested a local map.

No product or model account credentials are needed to use the instruction-only guide. Publisher identity verification and submission access must be completed in the OpenAI portal by the owner. Legal attestations require the owner's express approval. A built ZIP, schema validation or repository installation is not public-directory acceptance.

## Privacy

The guide operates on material the user chooses to supply in chat. It does not collect or store it on a Contextary service, access local credentials, register connectors, or send content to a separate service. The chat host processes the conversation under its own terms and privacy policy. Users should redact private map details, personal paths and unrelated personal information. The separate Hammer MCP Ultimate desktop application has its own account and data-handling behavior; this guide provides no access to those capabilities.

Support: [repository issues](https://github.com/Contextary/Hammer-MCP-Plugins/issues). Terms: the packaged [LICENSE](../plugins/contextary-hammer-guide/LICENSE) and [third-party notices](../plugins/contextary-hammer-guide/THIRD-PARTY-NOTICES.md).

Current status: package prepared for submission. The signed-in OpenAI portal explicitly blocked creation/upload with "You need a verified developer identity before you can create or upload a plugin." The owner must complete the appropriate individual or business verification before the ZIP can be uploaded. No upload draft or public OpenAI Directory listing is claimed. [Official skills-only conversion and submission guide](https://developers.openai.com/plugins/guides/submit-claude-plugin).
