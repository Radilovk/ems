import test from 'node:test';
import assert from 'node:assert/strict';
import { devlogRow, DEVLOG_MAX_CHARS } from '../src/devlog.js';

test('devlog: a scale log is kept, unknown kinds and empty text are not', () => {
  assert.deepEqual(devlogRow({ kind: 'scale', text: 'a\nb' }), { kind: 'scale', text: 'a\nb' });
  assert.equal(devlogRow({ kind: 'x', text: 'a' }), null);
  assert.equal(devlogRow({ kind: 'scale', text: '  ' }), null);
  assert.equal(devlogRow({ kind: 'scale', text: 5 }), null);
});

test('devlog: a long log keeps its newest lines', () => {
  const t = 'old'.repeat(30000) + 'NEWEST';
  const r = devlogRow({ kind: 'scale', text: t });
  assert.equal(r.text.length, DEVLOG_MAX_CHARS);
  assert.ok(r.text.endsWith('NEWEST'));
});
