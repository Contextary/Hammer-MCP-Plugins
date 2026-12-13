'use strict';
const { spawn } = require('node:child_process');
const path = require('node:path');

// Node is provided by MCPB hosts such as Claude Desktop. No npm dependencies or installer runs at launch.
function launch({ platform = process.platform, environment = process.env, spawnProcess = spawn,
  bundleRoot = path.resolve(__dirname, '..'), stderr = process.stderr, finish = code => { process.exitCode = code; } } = {}) {
  if (platform !== 'win32') {
    stderr.write('Hammer MCP Ultimate requires a local Windows executor on the Hammer PC.\n');
    finish(1);
    return null;
  }
  if (!environment.SystemRoot || !path.win32.isAbsolute(environment.SystemRoot)) {
    stderr.write('Windows SystemRoot is missing or invalid; no server started.\n');
    finish(1);
    return null;
  }
  const command = path.win32.join(environment.SystemRoot, 'System32', 'WindowsPowerShell', 'v1.0', 'powershell.exe');
  const args = ['-NoLogo', '-NoProfile', '-NonInteractive', '-File', path.join(bundleRoot, 'scripts', 'start-hammer.ps1')];
  const child = spawnProcess(command, args, { stdio: 'inherit', windowsHide: true, shell: false });
  child.once('error', () => {
    stderr.write('Could not launch the local Hammer server. Run the bundled setup helper and reconnect.\n');
    finish(1);
  });
  child.once('exit', (code, signal) => finish(Number.isInteger(code) ? code : signal ? 1 : 0));
  return child;
}

if (require.main === module) {
  const child = launch();
  if (child) {
    for (const signal of ['SIGINT', 'SIGTERM']) {
      process.once(signal, () => { try { child.kill(); } catch { process.exitCode = 1; } });
    }
  }
}
module.exports = { launch };
