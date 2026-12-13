(function () {
  "use strict";
  var KEY = "aw_lang";
  var SUPPORTED = ["de", "ru", "fr"];

  // First visit to the English root: follow the browser language once, then remember the choice.
  try {
    if (window.AW_REDIRECT === 1 && !localStorage.getItem(KEY)) {
      var nav = (navigator.languages && navigator.languages[0]) || navigator.language || "";
      var code = nav.slice(0, 2).toLowerCase();
      localStorage.setItem(KEY, SUPPORTED.indexOf(code) >= 0 ? code : "en");
      if (SUPPORTED.indexOf(code) >= 0) { location.replace(code + "/" + location.hash); return; }
    }
  } catch (e) { /* storage blocked: stay on the page */ }

  document.querySelectorAll("a[data-lang]").forEach(function (a) {
    a.addEventListener("click", function () {
      try { localStorage.setItem(KEY, a.getAttribute("data-lang")); } catch (e) {}
      if (location.hash) a.href = a.href.split("#")[0] + location.hash;
    });
  });

  // Header state
  var top = document.querySelector(".top");
  function onScroll() { top.classList.toggle("scrolled", window.scrollY > 8); }
  window.addEventListener("scroll", onScroll, { passive: true });
  onScroll();

  // Mobile menu
  var burger = document.querySelector(".burger");
  var navEl = document.getElementById("nav");
  function setMenu(open) {
    navEl.classList.toggle("open", open);
    burger.setAttribute("aria-expanded", open ? "true" : "false");
  }
  burger.addEventListener("click", function () { setMenu(!navEl.classList.contains("open")); });
  navEl.addEventListener("click", function (e) { if (e.target.tagName === "A") setMenu(false); });

  // Language menu closes on outside click / Escape
  var lang = document.querySelector(".lang");
  document.addEventListener("click", function (e) { if (lang.open && !lang.contains(e.target)) lang.open = false; });
  document.addEventListener("keydown", function (e) {
    if (e.key === "Escape") { lang.open = false; setMenu(false); }
  });

  // Reveal on scroll + draw the waveform
  var items = document.querySelectorAll(".reveal");
  if (!("IntersectionObserver" in window)) {
    items.forEach(function (el) { el.classList.add("in"); });
  } else {
    var io = new IntersectionObserver(function (entries) {
      entries.forEach(function (en) {
        if (en.isIntersecting) { en.target.classList.add("in"); io.unobserve(en.target); }
      });
    }, { rootMargin: "0px 0px -8% 0px", threshold: 0.08 });
    items.forEach(function (el, i) {
      el.style.transitionDelay = (Math.min(i % 4, 3) * 70) + "ms";
      io.observe(el);
    });
  }

  // Active section in the nav
  var links = Array.prototype.slice.call(document.querySelectorAll(".nav a"));
  if ("IntersectionObserver" in window) {
    var so = new IntersectionObserver(function (entries) {
      entries.forEach(function (en) {
        if (!en.isIntersecting) return;
        links.forEach(function (l) { l.classList.toggle("on", l.getAttribute("href") === "#" + en.target.id); });
      });
    }, { rootMargin: "-45% 0px -50% 0px" });
    links.forEach(function (l) {
      var s = document.querySelector(l.getAttribute("href"));
      if (s) so.observe(s);
    });
  }
})();
