# Gemini CLI extension

## Install on the local Windows Hammer PC

With Node.js and Gemini CLI available, use:

```text
gemini extensions install https://github.com/Contextary/Hammer-MCP-Gemini
```

Review Gemini's installation consent, then restart its session. The root manifest exposes the hammer MCP server and four skills: hammer-setup, hammer-mapping, hammer-map-review and hammer-compile-doctor. Ask Gemini to use hammer-setup first. A model/provider account remains a user action; no credential is bundled.

The extension's dependency-free Node bridge queries the fixed Windows product uninstall registration with the Windows registry utility, checks the complete desktop/CLI/native installation and starts its installed CLI with separate --stdio and --auto arguments. Registry queries and the MCP child run with hidden windows and no shell interpolation. It respects registered custom/all-users paths and stops on an incomplete preferred installation. It never searches PATH for the product or runs an installer on connection.

When installation is requested, the existing setup helper validates the official installer identity, size and SHA-256 and silently installs the full application. Setup preserves credentials and normal execution/tool approvals. Sign-in, trial/license activation and editor selection remain user-controlled. Mapping tools require an active trial/license. Remote Linux, WSL and cloud/mobile execution cannot use this local editor integration.

## Validation and precise scope

Gemini CLI 0.73.0's official extension validator passed. Bridge tests cover non-Windows rejection, fixed registry discovery, custom paths with spaces, incomplete installations, argument boundaries, inherited stdio and error/exit behavior. A live read-only check of the new bridge against the existing full app passed initialize, tools/list (69 tools) and account_status. No product installation/upgrade, sign-in or map change was performed.

These are CLI/package and transport checks, not a claim that a Gemini model account completed a mapping task or that a clean-machine installation was tested.

## Gallery discovery

The dedicated public Contextary/Hammer-MCP-Gemini repository contains gemini-extension.json at its root and a complete Windows extension archive. Its gemini-cli-extension GitHub topic requests automatic gallery discovery. A topic or a successful package validation is not confirmation of a gallery listing. The official crawler can take time to index a new manifest; check the gallery before claiming acceptance. The shared plugin repository remains the authoring source; do not install its older MCPB/plugin ZIPs as Gemini extensions.

References: [extension reference](https://geminicli.com/docs/extensions/reference/) and [gallery publication](https://geminicli.com/docs/extensions/releasing/).
