# Hammer Mapping Guide by Contextary

An instruction-only plugin from Contextary for discussing Garry's Mod maps and Source compile logs supplied in chat.

It includes two skills:

- **mapping-review:** turn supplied screenshots, layouts and mapper notes into an evidence-based review and a short manual inspection plan.
- **compile-log-guide:** explain the first causal failure in a supplied VBSP, VVIS or VRAD log and propose the smallest next inspection or repair.

This package contains only instructions, metadata, its logo and legal notices. It does not register an MCP server, run scripts, install software, access local credentials, inspect a live editor or edit maps. It can discuss the material you supply in a chat without a local executor. Its explanations are not a successful map check or playtest.

## Install from the repository marketplace

```text
claude plugin marketplace add Contextary/Hammer-MCP-Plugins
claude plugin install hammer-mapping-guide@contextary-hammer
```

Start a new chat and invoke `/hammer-mapping-guide:mapping-review` or `/hammer-mapping-guide:compile-log-guide`. Directory listing and review are separate from repository marketplace availability.

Try: “Here is my compile log. Identify the first causal error, distinguish later consequences, and give the smallest manual repair plan. State what cannot be verified from this log.”

## Need live editor tools?

The separate [Hammer MCP Ultimate integration](https://github.com/Contextary/Hammer-MCP-Plugins) provides local Windows editor access, full-application setup and MCP tools. Its mapping tools require an active trial or license. Installing this guide does not install or activate that product, and does not create access to it. Product details: [contextary.dev](https://contextary.dev).

[License](LICENSE) · [Third-party notices](THIRD-PARTY-NOTICES.md). Not affiliated with Valve, OpenAI or Anthropic.

## Privacy

This instruction-only package operates on the material you choose to provide in your chat. It does not collect or store data on a Contextary service, register a connector, access local credentials or send chat material to another service. Your chat host still processes the conversation under its own terms and privacy policy. Do not provide private maps, credentials or personal information that is unnecessary for the discussion; paths in compile logs can be redacted. Following an external product link does not give that product access to the chat. The separate Hammer MCP Ultimate desktop application has its own account and data-handling behavior; this guide does not install it or activate those capabilities.
