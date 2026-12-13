# Hammer MCP Ultimate for Gemini CLI

This extension operates locally on the Windows PC running Garry's Mod Hammer or a supported GMod Hammer++ build. Its MCP connection uses the native CLI from the complete registered Hammer MCP Ultimate application. It cannot reach the editor from cloud, remote Linux, WSL or mobile execution.

Use the bundled hammer-setup skill for onboarding. Its verified setup helper installs the full desktop app, CLI, native components and runtimes only when setup is requested; connection itself never installs or upgrades software. Helpers live under plugins/hammer-mcp-ultimate/scripts relative to this extension root. Preserve execution policy, host approvals and existing credentials.

Call account_status before map work. The user completes account_sign_in in their browser and controls trial/license activation. Call hammer_status and establish the intended editor/map before inspection or edits. Preserve backups and separate approval for compilation and packing. The hammer-map-review skill is read-only. Never print account details or tokens in public reports.

Skills: hammer-setup, hammer-mapping, hammer-map-review and hammer-compile-doctor. The product is commercial; an active trial/license is needed for mapping tools. Skill explanations and proposed changes are not proof that an editor operation succeeded.
