/*
 * XEMS × YouTube — injected into m.youtube.com inside the Bluetens page's WebView (wearable/bluetens/BluetensTube).
 * docs/xems-bluetens.md § YouTube. Three parts:
 *  1. the "data" layer of YT Контрол (Radilovk/Game, yt-control/src/hook.js, the owner's own project), verbatim:
 *     ads and Shorts are cut from YouTube's JSON before the player sees them — no ad interrupts the session;
 *  2. the page shows only the picture; XEMS drives it (play / pause / seek / speed) and reads the video's own clock
 *     (currentTime, 40 ms) — the pads follow it;
 *  3. "learning" a clip: the video element's sound through WebAudio, cut into 20 ms buckets by the clip's own time
 *     (the music engine's bands: full, bass ≤ 150 Hz 2-pole, mid, treble ≥ 2.5 kHz) — so it works at 2× and silent.
 *     Only these numbers leave the page; the sound itself is never kept.
 */
(function () {
  'use strict';
  if (window.top !== window || window.__xemsYtHook) return;
  window.__xemsYtHook = true;
  const YTC = {};
  YTC.pageHook = function YTC_PAGE_HOOK() {
    'use strict';
    if (window.__ytcHook) return;
    window.__ytcHook = true;

    const KEY = 'ytc-settings';
    const origParse = JSON.parse;
    const parse = (s) => origParse.call(JSON, s);
    const D = { enabled: true, blockShorts: true, hideAds: true, hideMixes: false, hideLive: false, hideWatched: false,
      hideRelated: false, hideShelves: false, blockedWords: '', blockedChannels: '', minDuration: 0 };
    let S = D, words = [], channels = [];
    const stats = { shorts: 0, ads: 0, filtered: 0 };

    function load() {
      let s = null;
      try { s = parse(localStorage.getItem(KEY) || 'null'); } catch (e) { /* */ }
      S = Object.assign({}, D, s || {});
      const list = (t) => String(t || '').split(/[\n,]+/).map((x) => x.trim().toLowerCase()).filter(Boolean);
      words = list(S.blockedWords);
      channels = list(S.blockedChannels).map((x) => { const m = x.match(/@([^/?#\s]+)/); return m ? m[1] : x; });
    }
    load();
    document.addEventListener('ytc-settings', load);

    // ---------- Слушане във фонов режим ----------
    // YouTube спира видеото, когато страницата стане "скрита" (заключен екран, друго приложение).
    // Страницата винаги вижда "visible", а събитието visibilitychange не стига до кода на YouTube.
    if (S.enabled && S.backgroundPlay !== false) {
      const vis = { hidden: false, webkitHidden: false, visibilityState: 'visible', webkitVisibilityState: 'visible' };
      for (const k in vis) {
        try { Object.defineProperty(Document.prototype, k, { configurable: true, get: () => vis[k] }); } catch (e) { /* */ }
        try { Object.defineProperty(document, k, { configurable: true, get: () => vis[k] }); } catch (e) { /* */ }
      }
      const stop = (e) => { e.stopImmediatePropagation(); };
      for (const t of ['visibilitychange', 'webkitvisibilitychange']) {
        window.addEventListener(t, stop, true);
        document.addEventListener(t, stop, true);
      }
    }

    // ---------- Команди от интерфейса (друг "свят") към плейъра ----------
    document.addEventListener('ytc-cmd', (e) => {
      let c = {};
      try { c = parse(String(e.detail || '{}')); } catch (x) { return; }
      const p = document.getElementById('movie_player') || document.querySelector('.html5-video-player');
      if (!p) return;
      try {
        if (c.cmd === 'cc-on') {
          if (p.loadModule) p.loadModule('captions');
          if (p.setOption) p.setOption('captions', 'track', c.lang ? { languageCode: c.lang } : {});
        } else if (c.cmd === 'cc-off') {
          if (p.setOption) p.setOption('captions', 'track', {});
          if (p.unloadModule) p.unloadModule('captions');
        } else if (c.cmd === 'play' && p.playVideo) p.playVideo();
        else if (c.cmd === 'pause' && p.pauseVideo) p.pauseVideo();
      } catch (x) { /* */ }
    });

    // ---------- помощни ----------
    const txt = (t) => !t ? '' : typeof t === 'string' ? t : t.simpleText || t.content ||
      (Array.isArray(t.runs) ? t.runs.map((r) => r.text || '').join('') : '');
    const urlOf = (ep) => (ep && ep.commandMetadata && ep.commandMetadata.webCommandMetadata &&
      ep.commandMetadata.webCommandMetadata.url) || '';

    const AD_KEYS = new Set([
      'adSlotRenderer', 'promotedSparklesWebRenderer', 'promotedSparklesTextSearchRenderer', 'promotedVideoRenderer',
      'compactPromotedVideoRenderer', 'searchPyvRenderer', 'inFeedAdLayoutRenderer', 'displayAdRenderer',
      'statementBannerRenderer', 'bannerPromoRenderer', 'mealbarPromoRenderer', 'companionSlotRenderer',
      'actionCompanionAdRenderer', 'merchandiseShelfRenderer', 'brandVideoSingletonRenderer', 'brandVideoShelfRenderer',
      'primetimePromoRenderer', 'adsEngagementPanelContentRenderer', 'videoMastheadAdV3Renderer', 'adBreakServiceRenderer',
      'compactMovieRenderer', 'movieOfferModuleRenderer',
    ]);
    const PLAYER_AD_KEYS = ['adPlacements', 'adSlots', 'playerAds'];
    const SHORTS_KEYS = new Set(['reelShelfRenderer', 'reelItemRenderer', 'shortsLockupViewModel', 'shortsLockupViewModelV2']);
    const VIDEO_KEYS = new Set(['videoWithContextRenderer', 'compactVideoRenderer', 'videoRenderer', 'gridVideoRenderer',
      'videoCardRenderer', 'playlistVideoRenderer']);
    const MIX_KEYS = new Set(['radioRenderer', 'compactRadioRenderer', 'playlistRenderer', 'compactPlaylistRenderer',
      'gridPlaylistRenderer', 'playlistWithContextRenderer']);
    const isShortsItemList = (arr) => Array.isArray(arr) && arr.some((c) => c && typeof c === 'object' &&
      (c.shortsLockupViewModel || c.shortsLockupViewModelV2 || c.reelItemRenderer ||
       (c.richItemRenderer && c.richItemRenderer.content && (c.richItemRenderer.content.shortsLockupViewModel || c.richItemRenderer.content.reelItemRenderer))));

    function videoReason(v) {
      const ep = v.navigationEndpoint || {};
      if (S.blockShorts && (ep.reelWatchEndpoint || /^\/shorts\//.test(urlOf(ep)))) return 'shorts';
      if (S.hideMixes && ep.watchEndpoint && /^RD/.test(ep.watchEndpoint.playlistId || '')) return 'filtered';
      const overlays = Array.isArray(v.thumbnailOverlays) ? v.thumbnailOverlays : [];
      if (S.blockShorts && overlays.some((o) => o.thumbnailOverlayTimeStatusRenderer && o.thumbnailOverlayTimeStatusRenderer.style === 'SHORTS')) return 'shorts';
      if (S.hideLive) {
        const live = overlays.some((o) => o.thumbnailOverlayTimeStatusRenderer && o.thumbnailOverlayTimeStatusRenderer.style === 'LIVE') ||
          (Array.isArray(v.badges) && v.badges.some((b) => b.metadataBadgeRenderer && /LIVE/.test(b.metadataBadgeRenderer.style || '')));
        if (live) return 'filtered';
      }
      if (S.hideWatched) {
        if (v.isWatched) return 'filtered';
        const rp = overlays.find((o) => o.thumbnailOverlayResumePlaybackRenderer);
        if (rp && rp.thumbnailOverlayResumePlaybackRenderer.percentDurationWatched >= 80) return 'filtered';
      }
      if (S.minDuration > 0) {
        let len = txt(v.lengthText);
        if (!len) { const ts = overlays.find((o) => o.thumbnailOverlayTimeStatusRenderer); len = ts ? txt(ts.thumbnailOverlayTimeStatusRenderer.text) : ''; }
        const m = len.match(/^(?:(\d+):)?(\d{1,2}):(\d{2})$/);
        if (m && (+(m[1] || 0) * 3600 + +m[2] * 60 + +m[3]) < S.minDuration * 60) return 'filtered';
      }
      if (words.length) {
        const t = (txt(v.headline) + ' ' + txt(v.title)).toLowerCase();
        if (words.some((w) => t.includes(w))) return 'filtered';
      }
      if (channels.length) {
        const by = v.shortBylineText || v.longBylineText || v.ownerText;
        const names = [txt(by).toLowerCase()];
        const runs = by && Array.isArray(by.runs) ? by.runs : [];
        for (const r of runs) {
          const be = r.navigationEndpoint && r.navigationEndpoint.browseEndpoint;
          if (be && be.canonicalBaseUrl) names.push(decodeURIComponent(be.canonicalBaseUrl).replace(/^\/@?/, '').toLowerCase());
        }
        if (channels.some((c) => names.includes(c))) return 'filtered';
      }
      return null;
    }

    // Връща причина, ако елементът от масив трябва да бъде махнат
    function itemReason(x) {
      if (!x || typeof x !== 'object' || Array.isArray(x)) return null;
      for (const k in x) {
        const v = x[k];
        if (S.hideAds && AD_KEYS.has(k)) return 'ads';
        if (S.blockShorts && SHORTS_KEYS.has(k)) return 'shorts';
        if (!v || typeof v !== 'object') continue;
        if (k === 'richItemRenderer' || k === 'richSectionRenderer') { const r = itemReason(v.content); if (r) return r; }
        if (S.blockShorts) {
          if (k === 'richShelfRenderer' && (v.isShorts || isShortsItemList(v.contents))) return 'shorts';
          if (k === 'gridShelfViewModel' && isShortsItemList(v.contents)) return 'shorts';
          if (k === 'shelfRenderer' && v.content && (isShortsItemList((v.content.horizontalListRenderer || {}).items) ||
              isShortsItemList((v.content.verticalListRenderer || {}).items))) return 'shorts';
          if (k === 'pivotBarItemRenderer' && (v.pivotIdentifier === 'FEshorts' || (v.navigationEndpoint && v.navigationEndpoint.reelWatchEndpoint))) return 'shorts';
          if ((k === 'guideEntryRenderer' || k === 'compactLinkRenderer') && v.navigationEndpoint && v.navigationEndpoint.reelWatchEndpoint) return 'shorts';
          if (k === 'tabRenderer' && /\/shorts\/?$/.test(urlOf(v.endpoint))) return 'shorts';
          if ((k === 'chipCloudChipRenderer' || k === 'searchFilterRenderer') && /^shorts$/i.test(txt(v.text || v.label).trim())) return 'shorts';
          if (k === 'lockupViewModel' && /SHORT/.test(v.contentType || '')) return 'shorts';
        }
        if (S.hideAds && k === 'engagementPanelSectionListRenderer' && /ads/.test(v.targetId || '')) return 'ads';
        if (S.hideMixes && (MIX_KEYS.has(k) || (k === 'lockupViewModel' && /PLAYLIST|PODCAST|MIX/.test(v.contentType || '')))) return 'filtered';
        if (S.hideShelves && (k === 'richShelfRenderer' || k === 'shelfRenderer') && !v.isShorts) return 'filtered';
        if (S.hideRelated && k === 'itemSectionRenderer' && v.sectionIdentifier === 'related-items') return 'filtered';
        if (VIDEO_KEYS.has(k)) { const r = videoReason(v); if (r) return r; }
      }
      return null;
    }

    const SKIP = new Set(['streamingData', 'responseContext', 'frameworkUpdates', 'microformat', 'trackingParams',
      'loggingDirectives', 'accessibility', 'accessibilityData', 'thumbnail', 'thumbnails', 'commandMetadata',
      'storyboards', 'captions', 'heartbeatParams', 'playbackTracking', 'videoDetails', 'attestation', 'annotations',
      'clickTrackingParams', 'serviceTrackingParams', 'webCommandMetadata', 'menu', 'richThumbnail', 'inlinePlaybackEndpoint']);
    function walk(o, depth) {
      if (!o || typeof o !== 'object' || depth > 60) return;
      if (Array.isArray(o)) {
        for (let i = o.length - 1; i >= 0; i--) {
          const r = itemReason(o[i]);
          if (r) { o.splice(i, 1); stats[r]++; } else walk(o[i], depth + 1);
        }
        return;
      }
      if (S.hideAds) for (const k of PLAYER_AD_KEYS) if (k in o) { delete o[k]; stats.ads++; }
      for (const k in o) { if (SKIP.has(k)) continue; const v = o[k]; if (v && typeof v === 'object') walk(v, depth + 1); }
    }

    let reported = false, statsTimer = 0;
    function prune(obj) {
      try {
        if (!S.enabled || !obj || typeof obj !== 'object') return obj;
        // само отговори на YouTube (всички имат responseContext), за да не пипаме чужди данни
        if (!('responseContext' in obj) && !('playerResponse' in obj) && !('onResponseReceivedActions' in obj)) return obj;
        // езиците на надписите за текущото видео – за бутона "CC"
        if (obj.captions && obj.videoDetails && obj.captions.playerCaptionsTracklistRenderer) {
          const r = obj.captions.playerCaptionsTracklistRenderer;
          const tracks = (r.captionTracks || []).map((t) => ({ lang: t.languageCode, name: txt(t.name), kind: t.kind || '', tr: !!t.isTranslatable }));
          document.documentElement.setAttribute('data-ytc-cc', JSON.stringify({ v: obj.videoDetails.videoId, tracks }));
        }
        walk(obj, 0);
        if (!reported) { reported = true; document.documentElement.setAttribute('data-ytc-hook', 'on'); }
        if (!statsTimer) statsTimer = setTimeout(() => {
          statsTimer = 0;
          document.documentElement.setAttribute('data-ytc-stats', JSON.stringify(stats));
        }, 500);
      } catch (e) { /* никога не чупим страницата */ }
      return obj;
    }

    // 0) YouTube е SPA: при докосване на Short сменя адреса с history.pushState. Спираме това още тук.
    try {
      for (const fn of ['pushState', 'replaceState']) {
        const orig = history[fn];
        history[fn] = function (state, title, url) {
          if (S.enabled && S.blockShorts && url && /^\/shorts(\/|$)/.test(new URL(String(url), location.href).pathname)) {
            stats.shorts++;
            document.dispatchEvent(new CustomEvent('ytc-shorts-blocked'));
            return undefined;
          }
          return orig.apply(this, arguments);
        };
      }
    } catch (e) { /* */ }

    // 1) JSON.parse – основният път на m.youtube.com
    const hookedParse = function parse(text, reviver) {
      const r = origParse.apply(this, arguments);
      return (typeof text === 'string' && text.length > 200) ? prune(r) : r;
    };
    try { Object.defineProperty(hookedParse, 'toString', { value: () => origParse.toString() }); } catch (e) { /* */ }
    JSON.parse = hookedParse;

    // 2) fetch(...).json()
    try {
      const origJson = Response.prototype.json;
      Response.prototype.json = function () { return origJson.apply(this, arguments).then(prune); };
    } catch (e) { /* */ }

    // 3) XHR с responseType = "json"
    try {
      const d = Object.getOwnPropertyDescriptor(XMLHttpRequest.prototype, 'response');
      if (d && d.get) Object.defineProperty(XMLHttpRequest.prototype, 'response', {
        configurable: true, enumerable: d.enumerable,
        get() { const r = d.get.call(this); return this.responseType === 'json' ? prune(r) : r; },
      });
    } catch (e) { /* */ }

    // 4) ако някой ден данните дойдат като готов обект, а не като низ
    for (const name of ['ytInitialData', 'ytInitialPlayerResponse']) {
      try {
        let val = window[name];
        Object.defineProperty(window, name, {
          configurable: true,
          get() { return val; },
          set(v) { val = (v && typeof v === 'object') ? prune(v) : v; },
        });
      } catch (e) { /* */ }
    }
  };
  try { YTC.pageHook(); } catch (e) { /* the page must never break */ }
})();

(function () {
  'use strict';
  if (window.top !== window || window.__xemsYt) return;
  window.__xemsYt = true;
  const B = () => window.XemsTube;

  // ---------- 2) only the picture ----------
  const CSS = 'html,body{background:#000!important;overflow:hidden!important}' +
    'ytm-mobile-topbar-renderer,#header-bar,header,ytm-pivot-bar-renderer,.watch-below-the-player,' +
    'ytm-single-column-watch-next-results-renderer,ytm-item-section-renderer,ytm-engagement-panel,' +
    'ytm-slim-video-metadata-section-renderer,.related-chips-slot-wrapper,ytm-companion-ad-renderer,' +
    '.ytp-unmute,.ytm-autonav-bar,ytm-paid-content-overlay-renderer' +
    '{display:none!important}' +
    '#player-container-id,.player-container{position:fixed!important;left:0!important;top:0!important;' +
    'width:100vw!important;height:100vh!important;max-height:none!important;z-index:2147483000!important;background:#000!important}' +
    '#player,#movie_player,.html5-video-player,.html5-video-container{width:100%!important;height:100%!important}' +
    'video{width:100%!important;height:100%!important;left:0!important;top:0!important;object-fit:contain!important}';
  function style() {
    if (document.getElementById('xems-yt-css') || !document.documentElement) return;
    const s = document.createElement('style');
    s.id = 'xems-yt-css';
    s.textContent = CSS;
    (document.head || document.documentElement).appendChild(s);
  }

  let V = null;
  let hold = true;                 // XEMS decides when it plays (YouTube's autoplay is held)
  let adMuted = false;
  // A paused video is not buffered by YouTube: once per clip it plays a moment silently, then waits at 0, ready
  let primed = false, priming = false;
  function prime(v) {
    primed = true;
    priming = true;
    const done = () => {
      if (!priming) return;
      priming = false;
      try { v.pause(); v.currentTime = 0; if (!adMuted) v.muted = false; } catch (e) { /* */ }
    };
    const tu = () => { if (v.currentTime > 0.3) { v.removeEventListener('timeupdate', tu); done(); } };
    v.addEventListener('timeupdate', tu);
    setTimeout(done, 5000);
    try { v.muted = true; const p = v.play(); if (p && p.catch) p.catch(() => { priming = false; }); } catch (e) { priming = false; }
  }
  const vid = () => {
    const v = document.querySelector('video');
    if (v && v !== V) {
      V = v;
      primed = false;
      v.addEventListener('play', () => { if (hold && !priming && !adShowing()) { try { v.pause(); } catch (e) { /* */ } } });
      v.addEventListener('loadstart', () => { primed = false; });
      v.addEventListener('ended', () => { if (L && !L.live) learnEnd(); });
    }
    return V;
  };
  function adShowing() {
    const p = document.getElementById('movie_player') || document.querySelector('.html5-video-player');
    return !!(p && /ad-showing|ad-interrupting/.test(p.className || ''));
  }
  // the DOM fallback: an ad that got through is skipped, silent
  function skipAd(v) {
    try {
      if (!v.muted) { v.muted = true; adMuted = true; }
      if (isFinite(v.duration) && v.duration > 0) v.currentTime = v.duration;
      const b = document.querySelector('.ytp-ad-skip-button,.ytp-ad-skip-button-modern,.ytp-skip-ad-button');
      if (b) b.click();
    } catch (e) { /* */ }
  }
  const videoId = () => { try { return new URLSearchParams(location.search).get('v') || ''; } catch (e) { return ''; } };
  // 0 none · 1 loading · 2 ready (paused) · 3 playing · 4 buffering · 5 ad · 6 ended · 7 error
  function state(v) {
    if (adShowing()) return 5;
    if (priming) return 1;
    if (v.error) return 7;
    if (v.ended) return 6;
    if (!v.paused) return v.readyState < 3 ? 4 : 3;
    return v.readyState >= 1 && isFinite(v.duration) && v.duration > 0 ? 2 : 1;
  }
  let lastRows = 0, lastInfo = 0;
  /** Every 2 s: what the page shows — so the trainer's log says why a clip does not come (no video, an error). */
  function info(b, v) {
    const now = Date.now();
    if (!b.info || now - lastInfo < 2000) return;
    lastInfo = now;
    const err = document.querySelector('.ytp-error,.ytm-player-error-message-renderer,ytm-player-error-message-renderer,.player-error-message');
    const s = location.href.slice(0, 90) + ' · ' + (v ? 'video rs=' + v.readyState + ' paused=' + v.paused + ' t=' +
      v.currentTime.toFixed(1) + ' muted=' + v.muted + (priming ? ' priming' : '') + (primed ? ' primed' : '') : 'няма <video>') +
      (err ? ' · грешка: ' + (err.innerText || '').replace(/\s+/g, ' ').slice(0, 120) : '') +
      ' · ' + (document.title || '').slice(0, 60);
    try { b.info(s); } catch (e) { /* */ }
    // the device's sound delay, measured by the browser (a Bluetooth speaker included) — the pads move by it
    try {
      if (!latCtx) latCtx = ctx || new (window.AudioContext || window.webkitAudioContext)();
      if (latCtx.state === 'suspended' && V && !V.paused) latCtx.resume();
      const l = ((latCtx.baseLatency || 0) + (latCtx.outputLatency || 0)) * 1000;
      if (b.lat && latCtx.outputLatency > 0) b.lat(l);       // only a real measurement (a running context)
    } catch (e) { /* */ }
  }
  let latCtx = null;
  function tick() {
    style();
    const b = B();
    const v = vid();
    if (!b) return;
    info(b, v);
    if (!v) { b.t(-1, 0, 1, 1, videoId(), document.title || ''); return; }
    if (adShowing()) skipAd(v);
    else if (adMuted) { adMuted = false; v.muted = false; }
    if (hold && !primed && !adShowing() && v.readyState >= 1) prime(v);
    b.t(v.currentTime, isFinite(v.duration) ? v.duration : 0, state(v), v.playbackRate, videoId(), document.title || '');
    const now = Date.now();
    if (L && L.rows.length && now - lastRows > 700) {
      lastRows = now;
      if (L.live) { if (b.hear) b.hear(L.rows.join(';')); } else b.learn(L.rows.join(';'), L.heard);
      L.rows = [];
    }
  }
  setInterval(tick, 40);

  // ---------- 3) learning: the sound of the video, by the clip's own time ----------
  let ctx = null, src = null, out = null, proc = null, L = null;
  function graph(v) {
    if (!ctx) ctx = new (window.AudioContext || window.webkitAudioContext)();
    if (!src) {
      src = ctx.createMediaElementSource(v);
      out = ctx.createGain();
      src.connect(out);
      out.connect(ctx.destination);
    }
  }
  function flush() {
    if (L.b < 0 || !L.f) return;
    const f = L.f;
    L.rows.push(L.b + ',' + Math.sqrt(L.sq / f).toPrecision(5) + ',' + (L.sb / f).toPrecision(5) + ',' +
      (L.sm / f).toPrecision(5) + ',' + (L.st / f).toPrecision(5));
    L.sq = L.sb = L.sm = L.st = 0;
    L.f = 0;
  }
  function learnEnd() {
    flush();
    const b = B();
    // the quality: the samples' speed against the video's — far apart = the tablet dropped sound (learn slower)
    try { if (b && b.learnQ && L.nominal) b.learnQ(L.slope / L.nominal); } catch (e) { /* */ }
    if (b) { b.learn(L.rows.join(';'), L.heard); b.learnEnd(); }
    L.rows = [];
    stopLearn();
  }
  function stopLearn() {
    const live = L && L.live;
    try { if (proc) { src.disconnect(proc); proc.disconnect(); } } catch (e) { /* */ }
    proc = null;
    L = null;
    if (live) return;                                         // listening only: the video plays on
    if (out) out.gain.value = 1;
    if (V) { V.playbackRate = 1; hold = true; try { V.pause(); } catch (e) { /* */ } }
  }

  /** The sound of the video by the clip's own time, as rows of 20 ms buckets (learning, or listening live). */
  function attach(live) {
    const sr = ctx.sampleRate;
    // pos: the clip's ms at the next block, counted from the samples themselves (exact at any speed); off: the
    // video's own clock averaged over many blocks (coarse on a tablet, right on average) — the two together
    L = { live, a1: 1 - Math.exp(-2 * Math.PI * 150 / sr), a2: 1 - Math.exp(-2 * Math.PI * 2500 / sr), sr,
      lp1: 0, lp2: 0, lpT: 0, b: -1, sq: 0, sb: 0, sm: 0, st: 0, f: 0, rows: [], heard: 0, wait: true,
      s: 0, k: 0, S: 0, C: 0, SS: 0, SC: 0 };
    proc = ctx.createScriptProcessor(2048, 1, 1);
    proc.onaudioprocess = (e) => {
      const o = e.outputBuffer.getChannelData(0);
      o.fill(0);
      if (!L || !V || V.paused || V.readyState < 3 || adShowing()) { if (L) L.wait = true; return; }
      const x = e.inputBuffer.getChannelData(0);
      const n = x.length;
      const step = V.playbackRate * 1000 / L.sr;
      const ct = V.currentTime * 1000;                       // ~ the end of this block
      // the clip's ms of sample s: a straight line fitted through every (samples so far, video clock) — the samples
      // give the fine steps, the video's clock (coarse on a tablet, and the true speed differs from the nominal at
      // 4×) gives the slope and the start on average
      const fit = (s) => {
        if (L.k < 8) return L.C / L.k + (s - L.S / L.k) * step;
        const d = L.k * L.SS - L.S * L.S;
        const a = d !== 0 ? (L.k * L.SC - L.S * L.C) / d : step;
        return (L.C - a * L.S) / L.k + a * s;
      };
      if (!L.wait && L.k > 0 && Math.abs(fit(L.s + n) - ct) > 600) L.wait = true;   // a seek / a stall
      if (L.live && L.k > 240) L.wait = true;               // live: a fresh line every ~10 s (XEMS nudges the speed)
      if (L.wait) { L.s = 0; L.k = 0; L.S = 0; L.C = 0; L.SS = 0; L.SC = 0; L.wait = false; }
      const s0 = L.s;
      L.s += n;
      L.k++; L.S += L.s; L.C += ct; L.SS += L.s * L.s; L.SC += L.s * ct;
      const t0 = fit(s0), t1 = fit(L.s);
      const base = t0, stepNow = (t1 - t0) / n;
      L.nominal = step;
      L.slope = stepNow;
      for (let i = 0; i < n; i++) {
        const t = base + i * stepNow;
        const k = t <= 0 ? 0 : Math.floor(t / 20);
        if (k !== L.b) { flush(); L.b = k; }
        const s = x[i] * 32768;
        L.lp1 += L.a1 * (s - L.lp1);
        L.lp2 += L.a1 * (L.lp1 - L.lp2);
        L.sq += s * s;
        L.sb += L.lp2 * L.lp2;
        L.lpT += L.a2 * (s - L.lpT);
        const h = s - L.lpT;
        L.st += h * h;
        const m = L.lpT - L.lp2;
        L.sm += m * m;
        L.f++;
        if (x[i] > 1e-4 || x[i] < -1e-4) L.heard++;
      }
    };
    src.connect(proc);
    proc.connect(ctx.destination);
  }

  window.XEMSYT = {
    play() { hold = false; primed = true; priming = false; const v = vid(); if (v) { if (ctx) ctx.resume(); if (out) out.gain.value = 1; v.muted = false; v.play(); } },
    pause() { const v = vid(); if (v) v.pause(); },   // the trainer may play it again in YouTube itself: the pads follow
    seek(ms) { const v = vid(); if (v) v.currentTime = Math.max(0, ms / 1000); },
    rate(r) { const v = vid(); if (v) v.playbackRate = r; },
    learn(rate, silent) {
      const v = vid();
      if (!v) return false;
      graph(v);
      out.gain.value = silent ? 0 : 1;
      attach(false);
      hold = false;
      priming = false;
      v.muted = false;
      v.playbackRate = rate;
      v.currentTime = 0;
      ctx.resume();
      v.play();
      return true;
    },
    unlearn() { if (L) stopLearn(); },
    // the real sound while it plays, for the check of the impulse map against it (XEMS compares, nothing changes here)
    listen(on) {
      const v = vid();
      if (!on) { if (L && L.live) stopLearn(); return true; }
      if (!v || L) return false;
      try {
        if (!ctx) ctx = new (window.AudioContext || window.webkitAudioContext)();
        const go = () => { if (ctx.state !== 'running' || L) return; graph(v); attach(true); };
        if (ctx.state === 'running') go(); else ctx.resume().then(go, () => {});
      } catch (e) { return false; }
      return true;
    },
    gain(g) { if (out) out.gain.value = g; },
  };
})();
