# Third-party notices

Hammer MCP Ultimate is commercial software (see [LICENSE](LICENSE)). It contains, is built with and redistributes the
components below, which keep their own licenses.

## Based on Hammer-MCP by EpicMorg

Parts of Hammer MCP Ultimate come from [Hammer-MCP](https://github.com/EpicMorg/Hammer-MCP) by EpicMorg, used under
this license:

```text
MIT License

Copyright (c) 2026 EpicMorg

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## Shipped in `hammer-mcp.exe`

| Component | Version | License | Project |
|---|---|---|---|
| .NET runtime, ASP.NET Core, Windows Forms | 10 | MIT | https://github.com/dotnet/runtime · https://github.com/dotnet/aspnetcore · https://github.com/dotnet/winforms |
| Model Context Protocol C# SDK (`ModelContextProtocol`, `.Core`, `.AspNetCore`) | 2.4.0 | Apache-2.0 | https://github.com/modelcontextprotocol/csharp-sdk |
| Microsoft.Extensions.AI.Abstractions and other `Microsoft.Extensions.*` packages | 10.x | MIT | https://github.com/dotnet/extensions |
| Sledge.Formats, Sledge.Formats.Map, Sledge.Formats.GameData (`.vmf` brush geometry for map layout / blockout; FGD as an alternative parser) | 1.2.9 / 1.1.8 | MIT | https://github.com/LogicAndTrick/sledge-formats |
| ValveKeyValue (`.vmt`, `GameConfig.txt`, KeyValues) | 0.80 | MIT | https://github.com/ValveResourceFormat/ValveKeyValue |
| Microsoft Edge WebView2 SDK (`Microsoft.Web.WebView2`: hosts the whole app UI; uses the WebView2 Runtime installed with Windows) | 1.0.4370.26 | BSD-3-Clause | https://www.nuget.org/packages/Microsoft.Web.WebView2 |

The desktop frontend is built with [shadcn/ui](https://ui.shadcn.com/) and React. The desktop release includes
FRONTEND-LICENSES.md for bundled npm dependencies and SHADCN-LICENSE.md for the shadcn/ui component source.
The AI Apps page bundles logos from [Lobe Icons](https://github.com/lobehub/lobe-icons) version 1.101.0.
Its MIT license is included with the embedded logo assets. Product names and logos belong to their respective owners.

## In the installer

| Component | License | Project |
|---|---|---|
| Inno Setup (the setup and uninstall program) | [Inno Setup License](https://jrsoftware.org/files/is/license.txt), Copyright (C) 1997-2026 Jordan Russell, portions Copyright (C) 2000-2026 Martijn Laan | https://jrsoftware.org/ |
| Microsoft Edge WebView2 Evergreen Bootstrapper (run only on computers without the WebView2 Runtime) | Microsoft Software License Terms | https://developer.microsoft.com/microsoft-edge/webview2/ |

## Build and tests only (not shipped)

| Component | Version | License | Project |
|---|---|---|---|
| xUnit.net v3 | 4.0.3 | Apache-2.0 | https://github.com/xunit/xunit |
| Microsoft.NET.Test.Sdk, Microsoft.Testing.Platform | 18.x / 2.x | MIT | https://github.com/microsoft/vstest · https://github.com/microsoft/testfx |

## Planned (not used yet)

| Component | License | Use |
|---|---|---|
| MinHook or Microsoft Detours | BSD-2-Clause / MIT | expert-mode inject adapters (C++) |
| Zydis | MIT | signature scanning in adapters (C++) |

## Reference material (no code used)

- hammer-mcp by Project Society Studio, MIT License, Copyright (c) 2026 Project Society Studio. The Source mapping
  knowledge topics (`Hammer-MCP/MCP-Server-App/src/HammerMcp.Server/Knowledge/`) were informed by its `source-mapping` skill as a checklist of
  topics and facts. The text was written independently for Garry's Mod and this server's tools; no passages are copied.

## Protocols and prior art (no code used)

- Hammer shell channel (`Worldcraft_ShellMessageWnd`, `WM_COPYDATA` text commands) as published by Valve in the
  Source SDK 2013: `src/public/editor_sendcommand.{h,cpp}`, `src/game/server/wcedit.cpp`.
- Hammer++ by ficool2 — the shell channel is present since build 8867.
- Menu command ids were read from the resources of shipped editor binaries.

Hammer-MCP contains no Valve source code. Valve, Hammer and Source are trademarks of Valve Corporation.
