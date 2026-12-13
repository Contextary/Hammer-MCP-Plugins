'use strict';
const { execFileSync, spawn } = require('node:child_process');
const fs = require('node:fs');
const path = require('node:path');

const productKey = 'Software\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\{B6F1E0C4-7A2D-4C39-9E55-2D8A1F6C3B71}_is1';
const requiredFiles = ['hammer-mcp.exe', 'hammer-mcp-cli.exe', 'native\\hmcp-injector32.exe',
  'native\\hmcp-adapter-x86.dll', 'native\\hmcp-injector64.exe', 'native\\hmcp-adapter-x64.dll'];

// Read the same fixed product registration as the verified setup helpers. Never search PATH for the product.
function discover({ environment = process.env, query = execFileSync, isFile = p => fs.statSync(p).isFile() } = {}) {
  const systemRoot = environment.SystemRoot || environment.SYSTEMROOT;
  if (!systemRoot || !/^[a-z]:[\\/]/i.test(systemRoot)) throw Error('Windows SystemRoot is missing or invalid.');
  const reg = path.win32.join(systemRoot, 'System32', 'reg.exe');
  for (const hive of ['HKCU', 'HKLM']) {
    for (const view of ['64', '32']) {
      let output;
      try {
        output = query(reg, ['query', `${hive}\\${productKey}`, '/v', 'InstallLocation', `/reg:${view}`],
          { encoding: 'utf8', windowsHide: true, shell: false, timeout: 3000, stdio: ['ignore', 'pipe', 'pipe'] });
      } catch { continue; }
      const location = String(output).match(/^\s*InstallLocation\s+REG_SZ\s+(.+?)\s*$/m)?.[1];
      if (!location || !/^[a-z]:[\\/]/i.test(location)) throw Error('Invalid Hammer product registration. Repair with the official installer.');
      // Stop at the first registration, even if incomplete: do not silently select a different installation.
      for (const relative of requiredFiles) {
        let found = false;
        try { found = isFile(path.win32.join(location, relative)); } catch { /* missing component */ }
        if (!found) throw Error('Incomplete full Hammer installation. Repair with the official installer.');
      }
      return path.win32.join(location, 'hammer-mcp-cli.exe');
    }
  }
  throw Error('Full Hammer MCP Ultimate installation not found. Use the hammer-setup skill, then reconnect.');
}

function launch({ platform = process.platform, environment = process.env, query, isFile,
  spawnProcess = spawn, stderr = process.stderr, finish = c => { process.exitCode = c; } } = {}) {
  if (platform !== 'win32') {
    stderr.write('Hammer MCP Ultimate requires a local Windows executor on the Hammer PC.\n');
    finish(1);
    return null;
  }
  let command;
  try { command = discover({ environment, query, isFile }); }
  catch (error) { stderr.write(error.message + '\n'); finish(1); return null; }
  const child = spawnProcess(command, ['--stdio', '--auto'], { stdio: 'inherit', windowsHide: true, shell: false });
  child.once('error', () => { stderr.write('Could not launch the installed Hammer MCP server.\n'); finish(1); });
  child.once('exit', (code, signal) => finish(Number.isInteger(code) ? code : signal ? 1 : 0));
  return child;
}

if (require.main === module) {
  const child = launch();
  if (child) for (const signal of ['SIGINT', 'SIGTERM']) {
    process.once(signal, () => { try { child.kill(); } catch { process.exitCode = 1; } });
  }
}
module.exports = { discover, launch, requiredFiles };
