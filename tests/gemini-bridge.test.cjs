'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { EventEmitter } = require('node:events');
const { discover, launch, requiredFiles } = require('../server/gemini-stdio.cjs');

test('unsupported platforms never query or start a process', () => {
  let code; let message = '';
  assert.equal(launch({ platform: 'linux', query: () => assert.fail(), spawnProcess: () => assert.fail(),
    finish: c => { code = c; }, stderr: { write: m => { message += m; } } }), null);
  assert.equal(code, 1); assert.match(message, /local Windows/);
});

test('missing SystemRoot cannot resolve a helper from PATH', () => {
  assert.throws(() => discover({ environment: {}, query: () => assert.fail() }), /SystemRoot/);
});

test('registered custom path with spaces is passed as one native executable, preserving stdio', () => {
  const calls = []; const child = new EventEmitter(); let code;
  const result = launch({ platform: 'win32', environment: { SYSTEMROOT: 'C:\\Windows' },
    query: (command, args, options) => {
      calls.push({ command, args, options });
      if (calls.length === 1) throw Error('No HKCU64 registration');
      return '    InstallLocation    REG_SZ    D:\\Apps With Spaces\\Hammer\r\n';
    }, isFile: () => true,
    spawnProcess: (command, args, options) => {
      assert.equal(command, 'D:\\Apps With Spaces\\Hammer\\hammer-mcp-cli.exe');
      assert.deepEqual(args, ['--stdio', '--auto']);
      assert.deepEqual(options, { stdio: 'inherit', windowsHide: true, shell: false }); return child;
    }, finish: c => { code = c; } });
  assert.equal(result, child); assert.equal(calls.length, 2);
  assert.equal(calls[0].command, 'C:\\Windows\\System32\\reg.exe');
  assert.match(calls[0].args[1], /^HKCU\\/); assert.equal(calls[1].args.at(-1), '/reg:32');
  assert.equal(calls[0].options.shell, false); assert.equal(calls[0].options.windowsHide, true);
  child.emit('exit', 7); assert.equal(code, 7);
});

test('an incomplete preferred installation cannot fall through to another registration', () => {
  let queries = 0;
  assert.throws(() => discover({ environment: { SystemRoot: 'C:\\Windows' }, query: () => {
    queries++; return ' InstallLocation REG_SZ C:\\Hammer\n';
  }, isFile: p => !p.endsWith(requiredFiles.at(-1)) }), /Incomplete/);
  assert.equal(queries, 1);
});

test('missing and non-absolute registrations never start the server', () => {
  assert.throws(() => discover({ environment: { SystemRoot: 'C:\\Windows' }, query: () => { throw Error('missing'); } }), /not found/);
  assert.throws(() => discover({ environment: { SystemRoot: 'C:\\Windows' }, query: () => ' InstallLocation REG_SZ relative\\path\n' }), /Invalid/);
});

test('native spawn failures do not expose account, environment or local paths', () => {
  let message = ''; let code; const child = new EventEmitter();
  launch({ platform: 'win32', environment: { SystemRoot: 'C:\\Windows' }, query: () => ' InstallLocation REG_SZ C:\\Hammer\n',
    isFile: () => true, spawnProcess: () => child, stderr: { write: m => { message += m; } }, finish: c => { code = c; } });
  child.emit('error', Error('private account path')); assert.equal(code, 1); assert.doesNotMatch(message, /private|C:\\/);
});
