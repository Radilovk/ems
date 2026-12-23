import { describe, it } from 'node:test';
import assert from 'node:assert/strict';
import { cleanActivity, todayHints, isDay } from '../src/activity.js';

const NOW = Date.UTC(2026, 11, 15, 17, 0);

describe('cleanActivity', () => {
  it('keeps the known fields in their ranges and drops the rest', () => {
    const a = cleanActivity({ steps: 8450.4, steps7: 9100, sleep: 6.54, rhr: 58, rhr14: 55, hrv: 44, hrv14: 50, weight: 72.44,
      kcal: 310, junk: 'x', workouts: [{ type: 'running', min: 30, kcal: 280, end: NOW - 5 * 3600e3 }, { type: 'bad type!', min: 0, end: NOW }] });
    assert.deepEqual(a, { steps: 8450, steps7: 9100, kcal: 310, sleep: 6.5, rhr: 58, rhr14: 55, hrv: 44, hrv14: 50, weight: 72.4,
      workouts: [{ type: 'running', min: 30, kcal: 280, end: NOW - 5 * 3600e3 }] });
  });
  it('refuses values out of range and an empty summary', () => {
    assert.deepEqual(cleanActivity({ steps: -5, rhr: 400, sleep: 30, weight: 2 }), null);
    assert.equal(cleanActivity(null), null);
    assert.equal(cleanActivity([1, 2]), null);
    assert.equal(cleanActivity({ workouts: [{ type: 'x', min: 20, end: NOW }] }).workouts[0].type, 'x');
    assert.equal(cleanActivity({ workouts: [{ type: 'x y', min: 20, end: NOW }] }).workouts[0].type, 'other');
  });
});

describe('todayHints — "Как е днес" for the trainer to confirm', () => {
  it('a good day: nothing', () => {
    assert.deepEqual(todayHints({ steps: 6000, sleep: 7.2, rhr: 56, rhr14: 55, hrv: 48, hrv14: 50 }, NOW), []);
  });
  it('short sleep → t_sleep', () => {
    assert.deepEqual(todayHints({ sleep: 5.5 }, NOW), ['t_sleep']);
  });
  it('a 30+ min training in 24 h, 60+ min in 48 h, or a lot of steps → t_active', () => {
    assert.deepEqual(todayHints({ workouts: [{ type: 'running', min: 45, end: NOW - 6 * 3600e3 }] }, NOW), ['t_active']);
    assert.deepEqual(todayHints({ workouts: [{ type: 'running', min: 45, end: NOW - 30 * 3600e3 }] }, NOW), []);
    assert.deepEqual(todayHints({ workouts: [{ type: 'running', min: 75, end: NOW - 30 * 3600e3 }] }, NOW), ['t_active']);
    assert.deepEqual(todayHints({ workouts: [{ type: 'running', min: 75, end: NOW - 50 * 3600e3 }] }, NOW), []);
    assert.deepEqual(todayHints({ steps: 900, steps1: 16000 }, NOW), ['t_active']);
    assert.deepEqual(todayHints({ workouts: [{ type: 'yoga', min: 20, end: NOW - 2 * 3600e3 }] }, NOW), []);
    assert.deepEqual(todayHints({ steps: 12500 }, NOW), ['t_active']);
  });
  it('the body under strain against the client\'s own norm → t_stress', () => {
    assert.deepEqual(todayHints({ rhr: 62, rhr14: 55 }, NOW), ['t_stress']);
    assert.deepEqual(todayHints({ hrv: 39, hrv14: 50 }, NOW), ['t_stress']);
    assert.deepEqual(todayHints({ rhr: 62 }, NOW), []);   // no norm yet — no judgement
  });
  it('all three together', () => {
    assert.deepEqual(todayHints({ sleep: 5, steps: 15000, rhr: 70, rhr14: 60 }, NOW), ['t_sleep', 't_active', 't_stress']);
  });
});

describe('isDay', () => {
  it('YYYY-MM-DD only', () => {
    assert.equal(isDay('2026-12-15'), true);
    assert.equal(isDay('2026-12-15T10'), false);
    assert.equal(isDay(20261215), false);
  });
});
