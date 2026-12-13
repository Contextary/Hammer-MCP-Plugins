'use strict';
const test = require('node:test');
const assert = require('node:assert/strict');
const { EventEmitter } = require('node:events');
const { launch } = require('../mcpb/server/index.cjs');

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
