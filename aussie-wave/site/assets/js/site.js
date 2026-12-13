(function () {
  "use strict";
  var KEY = "aw_lang";
  var SUPPORTED = ["de", "fr", "es", "ru", "bg"];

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
  var lang = document.querySelector(".lang");
  function onScroll() {
    top.classList.toggle("scrolled", window.scrollY > 8);
    if (window.scrollY < 300) document.querySelectorAll(".nav a.on").forEach(function (l) { l.classList.remove("on"); });
  }
  window.addEventListener("scroll", onScroll, { passive: true });
  onScroll();

  // Mobile menu
  var burger = document.querySelector(".burger");
  var navEl = document.getElementById("nav");
  function setMenu(open) {
    if (!navEl) return;
    navEl.classList.toggle("open", open);
    burger.setAttribute("aria-expanded", open ? "true" : "false");
  }
  if (burger && navEl) {
    burger.addEventListener("click", function () { setMenu(!navEl.classList.contains("open")); });
    navEl.addEventListener("click", function (e) { if (e.target.tagName === "A") setMenu(false); });
  }

  // Language menu closes on outside click / Escape
  document.addEventListener("click", function (e) { if (lang && lang.open && !lang.contains(e.target)) lang.open = false; });
  document.addEventListener("keydown", function (e) {
    if (e.key === "Escape") { if (lang) lang.open = false; setMenu(false); }
  });

  // Enquiry form -> /api/contact (Cloudflare Worker); mail link as fallback
  var form = document.getElementById("enquiry");
  if (form) {
    var msg = form.querySelector(".form-msg");
    var btn = form.querySelector("button[type=submit]");
    var label = btn.textContent;
    var t0 = Date.now();
    function show(kind, text, html) {
      msg.className = "form-msg " + kind;
      if (html) msg.innerHTML = html; else msg.textContent = text;
    }
    form.addEventListener("submit", function (e) {
      e.preventDefault();
      var f = form.elements;
      var emailOk = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(f.email.value.trim());
      var nameOk = f.name.value.trim().length > 1;
      f.name.parentNode.classList.toggle("bad", !nameOk);
      f.email.parentNode.classList.toggle("bad", !emailOk);
      f.consent.parentNode.classList.toggle("bad", !f.consent.checked);
      if (!nameOk || !emailOk || !f.consent.checked) { show("err", msg.getAttribute("data-req")); return; }
      var data = {
        interest: form.querySelector("input[name=interest]:checked").value,
        name: f.name.value.trim(), company: f.company.value.trim(), email: f.email.value.trim(),
        phone: f.phone.value.trim(), country: f.country.value.trim(), message: f.message.value.trim(),
        website: f.website.value, lang: form.getAttribute("data-lang"), elapsed: Date.now() - t0,
        page: location.href
      };
      btn.disabled = true; btn.textContent = btn.getAttribute("data-busy"); show("", "");
      fetch(form.getAttribute("action"), {
        method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(data)
      }).then(function (r) { if (!r.ok) throw new Error(r.status); return r.json(); })
        .then(function () { form.classList.add("sent"); show("ok", msg.getAttribute("data-ok")); })
        .catch(function () {
          var mail = form.getAttribute("data-mail");
          var a = document.createElement("a");
          a.href = "mailto:" + mail; a.textContent = mail;
          show("err", ""); msg.textContent = msg.getAttribute("data-err") + " "; msg.appendChild(a);
          btn.disabled = false; btn.textContent = label;
        });
    });
  }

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
