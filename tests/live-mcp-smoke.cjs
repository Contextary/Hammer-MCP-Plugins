'use strict';
// Explicit, read-only acceptance check against an already installed application. Never run setup or sign-in.
const { spawn } = require('node:child_process');
const readline = require('node:readline');
const path = require('node:path');
const assert = require('node:assert/strict');

async function main() {
  if (process.platform !== 'win32') throw Error('This live check requires the local Windows Hammer PC.');
  const entry = process.argv[2];
  if (!entry || !path.isAbsolute(entry)) throw Error('Pass the absolute path to the unpacked MCPB server/index.cjs.');
  const child = spawn(process.execPath, [entry], { stdio: ['pipe', 'pipe', 'pipe'], windowsHide: true, shell: false });
  child.stderr.resume(); // Diagnostics can include local paths. Do not copy them into the acceptance report.
  const pending = new Map();
  const lines = readline.createInterface({ input: child.stdout });
  lines.on('line', line => {
    let response;
    try { response = JSON.parse(line); } catch { return; }
    const handler = pending.get(response.id);
    if (handler) { pending.delete(response.id); handler(response); }
  });
  let nextId = 0;
  function request(method, params) {
    const id = ++nextId;
    return new Promise((resolve, reject) => {
      const timeout = setTimeout(() => { pending.delete(id); reject(Error('MCP request timed out.')); }, 20000);
      pending.set(id, response => { clearTimeout(timeout); response.error ? reject(Error('MCP returned a protocol error.')) : resolve(response.result); });
      child.stdin.write(JSON.stringify({ jsonrpc: '2.0', id, method, params }) + '\n');
    });
  }
  try {
    const initialized = await request('initialize', { protocolVersion: '2025-06-18', capabilities: {}, clientInfo: { name: 'hammer-public-package-acceptance', version: '0.3.0' } });
    assert.ok(initialized.serverInfo);
    child.stdin.write(JSON.stringify({ jsonrpc: '2.0', method: 'notifications/initialized' }) + '\n');
    const listed = await request('tools/list', {});
    assert.ok(listed.tools.some(tool => tool.name === 'account_status'));
    assert.ok(listed.tools.some(tool => tool.name === 'hammer_status'));
    const account = await request('tools/call', { name: 'account_status', arguments: {} });
    assert.ok(!account.isError);
    // Account content stays in memory; no personal identifiers or entitlement details are reported.
    console.log(`Passed live MCPB initialize, tools/list (${listed.tools.length} tools), and account_status over stdio. No installation, sign-in or map change performed.`);
  } finally {
    lines.close();
    child.stdin.end();
    child.kill();
  }
}
main().catch(() => { console.error('Live MCP acceptance failed. Inspect the local setup without publishing account data.'); process.exitCode = 1; });
