/**
 * The phone's activity before a training (the studio's booking app, XB-Studio: Health Connect, only after the client
 * says yes) → the studio's tablets. The booking server (aidiet) forwards one day summary per client when the phone
 * sends it — a few times a training at most — and the tablet takes it with its usual inbox poll (no new request).
 * The tablet shows it on the client step and pre-marks "Как е днес" (AiPersonal.TODAY) from it; the trainer decides.
 */

export const ACTIVITY_MAX_BYTES = 4 * 1024;
/** Only today matters to the training; a few days back give the trainer the context. */
export const ACTIVITY_KEEP_SEC = 3 * 86400;
export const ACTIVITY_BATCH = 100;

const num = (v, lo, hi, dec = 0) => {
  const n = Number(v);
  if (!Number.isFinite(n) || n < lo || n > hi) return undefined;
  const f = 10 ** dec;
  return Math.round(n * f) / f;
};

/** The summary as the booking server sends it → a clean copy (unknown fields dropped), or null if nothing is left. */
export function cleanActivity(d) {
  if (!d || typeof d !== 'object' || Array.isArray(d)) return null;
  const out = {
    steps: num(d.steps, 0, 100000), steps1: num(d.steps1, 0, 100000), steps7: num(d.steps7, 0, 100000), kcal: num(d.kcal, 0, 10000),
    sleep: num(d.sleep, 0, 16, 1), sleep1: num(d.sleep1, 0, 16, 1), rhr: num(d.rhr, 25, 150), rhr14: num(d.rhr14, 25, 150),
    hrv: num(d.hrv, 3, 300), hrv14: num(d.hrv14, 3, 300), weight: num(d.weight, 25, 350, 1),
  };
  if (Array.isArray(d.workouts)) {
    const ws = d.workouts.slice(0, 6).map((w) => ({
      type: /^[a-zA-Z_]{1,40}$/.test(String(w && w.type)) ? String(w.type) : 'other',
      min: num(w && w.min, 1, 600), kcal: num(w && w.kcal, 0, 5000), end: num(w && w.end, 1e12, 1e13),
    })).filter((w) => w.min && w.end);
    if (ws.length) out.workouts = ws;
  }
  Object.keys(out).forEach((k) => out[k] === undefined && delete out[k]);
  return Object.keys(out).length ? out : null;
}

/**
 * What the day says for "Как е днес" (AiPersonal.TODAY keys) — a suggestion the trainer confirms, never a diagnosis:
 *   t_sleep  — under 6 h of sleep last night;
 *   t_active — a training of 30+ min in the 24 h before (60+ min in all in the 48 h before), or 12 000+ steps today /
 *              15 000+ yesterday;
 *   t_stress — the body is under strain: resting pulse 5+ above the client's own 14-day norm, or HRV 20 %+ below it.
 * `nowMs` = when the tablet asks (the hours before are counted to then).
 */
export function todayHints(a, nowMs) {
  const h = [];
  if (!a) return h;
  if (a.sleep && a.sleep < 6) h.push('t_sleep');
  const ws = (a.workouts || []).filter((w) => nowMs - w.end < 48 * 3600e3 && w.end <= nowMs + 60e3);
  const trained = ws.some((w) => w.min >= 30 && nowMs - w.end < 24 * 3600e3) || ws.reduce((s, w) => s + w.min, 0) >= 60;
  if (trained || (a.steps && a.steps >= 12000) || (a.steps1 && a.steps1 >= 15000)) h.push('t_active');
  if ((a.rhr && a.rhr14 && a.rhr - a.rhr14 >= 5) || (a.hrv && a.hrv14 && a.hrv <= a.hrv14 * 0.8)) h.push('t_stress');
  return h;
}

/** YYYY-MM-DD, the studio's day as the booking server counted it. */
export function isDay(s) {
  return typeof s === 'string' && /^20\d\d-[01]\d-[0-3]\d$/.test(s);
}
