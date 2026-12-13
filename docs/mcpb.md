# Windows MCPB bundle

The `.mcpb` release asset is a real MCP Bundle with a Node entry point, built-in-only dependencies, the stdio bridge, full-app setup helpers, logo and license notices. Hosts that implement MCPB can install it from the release download. Compatibility is restricted to Windows and Node 20 or newer. Claude Desktop normally supplies Node; other hosts must supply the declared runtime.

## Before enabling the connection

Hammer MCP Ultimate is an external desktop product and must be fully installed on the editor's Windows PC. The MCPB does not contain a licensed application executable or a copy of just the CLI. Its included setup helper installs the **full official application** after verifying the release identity, size and SHA-256. It preserves existing full installations and user credentials, and does not activate a trial/license or sign the user in automatically.

Install the full app from [the official Windows releases](https://github.com/Contextary/Hammer-MCP-Ultimate-Download/releases), or extract the MCPB (it is a ZIP archive) to a temporary directory and run `scripts/setup.ps1` with Windows PowerShell when installation is requested. Review the helper and respect execution policy. You can also use the plugin marketplace's hammer-setup workflow. Do not use a remote URL for localhost.

After installing the full app, install/enable the MCPB using the host's supported extension controls. The bundle launches the registered installed CLI through Windows PowerShell with `--stdio --auto`. It reserves stdout for MCP, hides helper windows and propagates process failures. It does not run an installer on each connection. User data is not stored inside the bundle.

Use `account_status` and, if needed, `account_sign_in` from the local client. The user completes sign-in in their browser. The user starts a trial or activates a license through the app or installed CLI. Attach a supported Hammer editor through the app and reconnect before mapping. Multiple editors require deliberate selection.

The MCPB is a transport/distribution package. It does not automatically install the four Agent Plugin skills; use the repository marketplace package for those workflows. Server licensing, tool approvals, backups and compile/packing confirmations still apply. The bundle does not provide general Source 2 support, a cloud relay or cross-platform editor execution.

## Maintainers

Run `powershell.exe -NoProfile -File scripts/build-mcpb.ps1`. This builds the MCPB from an explicit allowlist into `out/` and generates `out/server.json` with the actual SHA-256 and public release URL. The script refuses to overwrite an existing version. Validate with `npm exec --yes --package=@anthropic-ai/mcpb@2.1.2 -- mcpb validate mcpb/manifest.json` and the official registry publisher before publication.
