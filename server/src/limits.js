/** Caps and rate-limit settings — stay safe on Workers free tier. */

export const LIMITS = {
  // the APK (with music, AI, band app, voice firmware) is ~17 MB and grows; a Worker holds 128 MB, the hash
  // of the file is made in memory once per registration (1.1.495: 12 MB refused the 16.6 MB release)
  maxApkBytes: 64 * 1024 * 1024,
  maxBodyBytes: 16 * 1024,
  activatePerMinutePerIp: 10,
  activatePerDayPerDevice: 20,
  refreshPerMinutePerDevice: 30,
  cardPerMinutePerDevice: 10,
  // AI brief (Gemini): a trainer types / speaks a few lines per client
  briefPerMinutePerDevice: 12,
  briefPerDayPerLicense: 600,
  // the coach's voice (src/tts.js): a phrase a few seconds long; the cache answers repeats without counting
  ttsPerMinutePerDevice: 40,
  // the trainer's words as text (src/stt.js): one suspected "окей тренер" + its command, a few seconds each
  sttPerMinutePerDevice: 20,
  cardFindPerMinutePerIp: 20,
  profilePerMinutePerIp: 10,
  inboxPerMinutePerDevice: 6,
  // the phone's activity, forwarded by the booking server (one Cloudflare address for all): per studio, a few per training
  activityPerMinutePerStudio: 60,
  sessionPerMinutePerDevice: 20,
  // the daily log of procedures / a VR headset's usage (a few requests a day; more only while catching up)
  usagePerMinutePerDevice: 10,
  measuresPerMinutePerDevice: 20,
  reportPerMinutePerDevice: 20,
  clientsPerMinutePerDevice: 20,
  historyPerMinutePerIp: 60,
  rateLimitRetentionSec: 7 * 86400,
};

export function limitsSummary() {
  return {
    max_apk_mb: LIMITS.maxApkBytes / (1024 * 1024),
    activate_per_minute_per_ip: LIMITS.activatePerMinutePerIp,
    activate_per_day_per_device: LIMITS.activatePerDayPerDevice,
    refresh_per_minute_per_device: LIMITS.refreshPerMinutePerDevice,
    apk_source: 'HTTPS URL only',
  };
}
