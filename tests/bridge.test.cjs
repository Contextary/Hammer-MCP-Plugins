'use strict';
const test = require('node:test');
const assert = require('node:assert/strict');
const { EventEmitter } = require('node:events');
const { launch } = require('../mcpb/server/index.cjs');

test('Cline submission icon is a real 400 by 400 PNG', () => {
  const bytes = require('node:fs').readFileSync(require('node:path').join(__dirname, '../assets/cline-icon-400.png'));
  assert.deepEqual(bytes.subarray(0, 8), Buffer.from([137,80,78,71,13,10,26,10]));
  assert.equal(bytes.readUInt32BE(16), 400);
  assert.equal(bytes.readUInt32BE(20), 400);
});

test('unsupported platforms fail without spawning or writing protocol stdout', () => {
  let exit;
  let message = '';
  const result = launch({ platform: 'linux', stderr: { write: text => message += text }, finish: code => exit = code,
    spawnProcess: () => { throw Error('Must not spawn'); } });
  assert.equal(result, null);
  assert.equal(exit, 1);
  assert.match(message, /local Windows/);
});

test('Windows uses fixed PowerShell path, inherited transport and no shell interpolation', () => {
  const child = new EventEmitter();
  let exit;
  const result = launch({ platform: 'win32', environment: { SystemRoot: 'C:\\Windows' }, bundleRoot: 'C:\\bundle with spaces',
    finish: code => exit = code, spawnProcess: (command, args, options) => {
      assert.equal(command, 'C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe');
      assert.deepEqual(args.slice(0, 4), ['-NoLogo', '-NoProfile', '-NonInteractive', '-File']);
      assert.match(args[4], /bundle with spaces/);
      assert.equal(options.stdio, 'inherit');
      assert.equal(options.windowsHide, true);
      assert.equal(options.shell, false);
      return child;
    } });
  assert.equal(result, child);
  child.emit('exit', 23, null);
  assert.equal(exit, 23);
});

test('launch errors fail without leaking local paths or environment', () => {
  const child = new EventEmitter();
  let exit;
  let message = '';
  launch({ platform: 'win32', environment: { SystemRoot: 'C:\\Windows' }, spawnProcess: () => child,
    stderr: { write: text => message += text }, finish: code => exit = code });
  child.emit('error', Error('private-user-path and secret token'));
  assert.equal(exit, 1);
  assert.doesNotMatch(message, /private-user-path|secret token/);
});

test('invalid SystemRoot never launches a program from PATH', () => {
  let exit;
  launch({ platform: 'win32', environment: { SystemRoot: 'relative' }, stderr: { write() {} }, finish: code => exit = code,
    spawnProcess: () => { throw Error('Must not spawn'); } });
  assert.equal(exit, 1);
});
