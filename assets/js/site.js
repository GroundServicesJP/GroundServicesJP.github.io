(function () {
  "use strict";

  function $(sel, root) { return (root || document).querySelector(sel); }
  function $$(sel, root) { return Array.prototype.slice.call((root || document).querySelectorAll(sel)); }
  function el(tag, cls, text) {
    var node = document.createElement(tag);
    if (cls) { node.className = cls; }
    if (text !== undefined) { node.textContent = text; }
    return node;
  }
  function save(key, value) { try { localStorage.setItem(key, value); } catch (e) {} }

  var strings = document.body.dataset;

  /* Language choice */
  $$(".lang-switch").forEach(function (link) {
    link.addEventListener("click", function () { save("gsjp-lang", link.dataset.lang); });
  });

  /* Phones and tablets: "Menu" in the bottom bar slides the side panel in */
  var panel = $("#side-panel");
  var opener = $(".bar-menu");
  if (panel && opener) {
    var root = document.documentElement;
    var setPanel = function (open) {
      root.classList.toggle("panel-open", open);
      opener.setAttribute("aria-expanded", String(open));
      if (open) { panel.focus(); }
    };
    opener.addEventListener("click", function (e) { e.preventDefault(); setPanel(!root.classList.contains("panel-open")); });
    $$(".panel-close, .panel-shade").forEach(function (a) {
      a.addEventListener("click", function (e) { e.preventDefault(); setPanel(false); });
    });
    document.addEventListener("keydown", function (e) { if (e.key === "Escape") { setPanel(false); } });
  }
  var barTop = $(".bar-top");
  if (barTop) {
    barTop.addEventListener("click", function (e) { e.preventDefault(); window.scrollTo({ top: 0, behavior: "smooth" }); });
  }

  /* Links to other sites open in a new tab (Markdown bodies carry no attributes). */
  $$("a[href]").forEach(function (a) {
    if (/^https?:$/.test(a.protocol) && a.host !== location.host) {
      a.target = "_blank";
      a.rel = "noopener";
    }
  });

  /* Wide tables scroll sideways inside their own box. The operator and spot tables
     (marked by _plugins/operators.rb and _plugins/table_filter.rb) get a field above
     them that takes keywords and leaves the rows that have them all. */
  function plain(text) {
    text = text.toLowerCase();
    return text.normalize ? text.normalize("NFKC") : text;   // full-width letters and digits match plain ones
  }
  $$("[data-toc-root] table").forEach(function (table) {
    var box = el("div", "table-scroll");
    table.parentNode.insertBefore(box, table);
    box.appendChild(table);

    if (!table.classList.contains("operators") && !(table.closest && table.closest(".filter-rows"))) { return; }
    var rows = $$("tbody > tr", table);
    if (!rows.length || $("[rowspan]", table)) { return; }   // cells that span rows cannot lose a row
    var input = el("input", "table-filter");
    input.type = "search";
    input.placeholder = strings.filter;
    input.setAttribute("aria-label", strings.filter);
    var none = el("p", "table-filter-none", strings.filterNone);
    none.setAttribute("role", "status");
    none.hidden = true;
    box.parentNode.insertBefore(input, box);
    box.parentNode.insertBefore(none, box.nextSibling);
    input.addEventListener("input", function () {
      var words = plain(input.value).split(/\s+/).filter(Boolean);
      var shown = 0;
      rows.forEach(function (row) {
        var text = plain(row.textContent);
        var hit = words.every(function (word) { return text.indexOf(word) !== -1; });
        row.hidden = !hit;
        if (hit) { shown += 1; }
        // every second row that is left is grey, as in the whole table
        row.style.background = words.length && hit ? (shown % 2 ? "#fff" : "#efefef") : "";
      });
      none.hidden = shown > 0;
    });
  });

  /* Clips play like animated pictures; with "reduce motion" set they wait for the reader */
  if (window.matchMedia && window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
    $$("video[autoplay]").forEach(function (video) {
      video.removeAttribute("autoplay");
      video.pause();
      video.controls = true;
    });
  }

  /* Content images that link to an image file open in the lightbox */
  $$("[data-toc-root] a[href]").forEach(function (a) {
    if ($("img", a) && /\.(jpe?g|png|gif|webp|avif|svg)$/i.test(a.pathname)) { a.classList.add("lightbox"); }
  });

  /* Table of contents */
  var article = $("[data-toc-root]");
  if (article) {
    var headings = $$("h2, h3, h4, h5", article);
    var firstH2 = $("h2", article);
    if (firstH2 && headings.length > 1) {
      headings.forEach(function (h, i) { if (!h.id) { h.id = "toc" + (i + 1); } });
      var box = el("nav", "toc");
      var title = el("p", "toc-title");
      title.appendChild(el("span", "toc-label", strings.toc));
      var button = el("button", "toc-toggle", "[" + strings.tocClose + "]");
      button.type = "button";
      button.setAttribute("aria-expanded", "true");
      title.appendChild(button);
      var list = el("ol", "toc-list");
      /* One nested list per heading level. */
      var stack = [list];
      headings.forEach(function (h) {
        var item = el("li");
        var a = el("a", null, h.textContent.trim());
        a.href = "#" + h.id;
        item.appendChild(a);
        var depth = parseInt(h.tagName.charAt(1), 10) - 2;
        if (depth < stack.length - 1) { stack.length = depth + 1; }
        var parent = stack[stack.length - 1].lastElementChild;
        if (depth > stack.length - 1 && parent) {
          var sub = el("ul");
          parent.appendChild(sub);
          stack.push(sub);
        }
        stack[stack.length - 1].appendChild(item);
      });
      button.addEventListener("click", function () {
        list.hidden = !list.hidden;
        button.textContent = "[" + (list.hidden ? strings.tocOpen : strings.tocClose) + "]";
        button.setAttribute("aria-expanded", String(!list.hidden));
      });
      box.appendChild(title);
      box.appendChild(list);
      firstH2.parentNode.insertBefore(box, firstH2);
      /* The box just added moves the headings, so jump to the requested one again. */
      if (location.hash) {
        var wanted = location.hash.slice(1);
        try { wanted = decodeURIComponent(wanted); } catch (e) {}
        var target = document.getElementById(wanted);
        if (target) { target.scrollIntoView(); }
      }
    }
  }

  /* Lightbox */
  var overlay = null;
  var opener = null;
  function closeLightbox() {
    if (!overlay) { return; }
    overlay.remove();
    overlay = null;
    document.body.classList.remove("noscroll");
    if (opener) { opener.focus({ preventScroll: true }); }
  }
  document.addEventListener("click", function (e) {
    var link = e.target.closest && e.target.closest("a.lightbox");
    if (!link || e.ctrlKey || e.metaKey || e.shiftKey || e.button !== 0) { return; }
    e.preventDefault();
    closeLightbox();
    opener = link;
    overlay = el("div", "lightbox-overlay");
    overlay.setAttribute("role", "dialog");
    overlay.setAttribute("aria-modal", "true");
    var img = el("img");
    img.src = link.href;
    img.alt = ($("img", link) || {}).alt || "";
    var close = el("button", "lightbox-close", "\u00d7");
    close.type = "button";
    close.setAttribute("aria-label", strings.close);
    overlay.appendChild(img);
    overlay.appendChild(close);
    overlay.addEventListener("click", closeLightbox);
    document.body.appendChild(overlay);
    document.body.classList.add("noscroll");
    close.focus();
  });
  document.addEventListener("keydown", function (e) {
    if (e.key === "Escape") { closeLightbox(); }
    if (e.key === "Tab" && overlay) { e.preventDefault(); $(".lightbox-close", overlay).focus(); }
  });

  /* Share */
  $$(".share-x").forEach(function (a) {
    a.href += "&url=" + encodeURIComponent(location.href);
  });
  $$(".share-copy").forEach(function (button) {
    button.addEventListener("click", function () {
      var status = $("span", button);
      var done = function () {
        status.textContent = strings.copied;
        setTimeout(function () { status.textContent = ""; }, 2000);
      };
      var fallback = function () {
        var area = el("textarea");
        area.value = location.href;
        document.body.appendChild(area);
        area.select();
        try { if (document.execCommand("copy")) { done(); } } catch (e) {}
        area.remove();
      };
      if (navigator.clipboard) {
        navigator.clipboard.writeText(location.href).then(done, fallback);
      } else {
        fallback();
      }
    });
  });

  /* Go to top */
  var toTop = $(".to-top");
  if (toTop) {
    var onScroll = function () { toTop.hidden = window.scrollY < 400; };
    window.addEventListener("scroll", onScroll, { passive: true });
    toTop.addEventListener("click", function () { window.scrollTo({ top: 0, behavior: "smooth" }); });
    onScroll();
  }

  /* X widgets (embedded posts and follow buttons), loaded once and only when used */
  if ($(".twitter-tweet, .twitter-follow-button")) {
    var script = el("script");
    script.src = "https://platform.twitter.com/widgets.js";
    script.async = true;
    script.charset = "utf-8";
    document.body.appendChild(script);
  }

  /* Search page */
  var page = $(".search-page");
  if (page) {
    var query = (new URLSearchParams(location.search).get("q") || "").trim();
    var input = $("input[name=q]", page);
    var status = $(".search-status", page);
    var results = $(".search-results", page);
    input.value = query;

    var norm = function (s) { return s.normalize("NFKC"); };
    var fold = function (s) { return s.toLowerCase(); };
    /* The index holds text with HTML entities: decode them. */
    var clean = function (s) {
      var decoded = new DOMParser().parseFromString(s.replace(/</g, "&lt;"), "text/html").body.textContent;
      return norm(decoded.replace(/\s+/g, " ").trim());
    };
    var highlight = function (parent, text, terms) {
      var lower = fold(text);
      var pos = 0;
      while (pos < text.length) {
        var at = -1;
        var len = 0;
        terms.forEach(function (term) {
          var i = lower.indexOf(term, pos);
          if (i !== -1 && (at === -1 || i < at || (i === at && term.length > len))) {
            at = i;
            len = term.length;
          }
        });
        if (at === -1) { break; }
        parent.appendChild(document.createTextNode(text.slice(pos, at)));
        parent.appendChild(el("mark", null, text.slice(at, at + len)));
        pos = at + len;
      }
      parent.appendChild(document.createTextNode(text.slice(pos)));
    };

    var terms = fold(norm(query)).split(/\s+/).filter(Boolean);
    if (terms.length) {
      fetch(page.dataset.index)
        .then(function (r) {
          if (!r.ok) { throw new Error(r.status); }
          return r.json();
        })
        .then(function (docs) {
          var found = [];
          docs.forEach(function (doc) {
            var title = norm(doc.title);
            var text = clean(doc.text);
            var all = fold(title + " " + text);
            if (!terms.every(function (t) { return all.indexOf(t) !== -1; })) { return; }
            var inTitle = terms.every(function (t) { return fold(title).indexOf(t) !== -1; });
            found.push({ url: doc.url, title: title, text: text, rank: inTitle ? 0 : 1 });
          });
          found.sort(function (a, b) { return a.rank - b.rank; });
          status.textContent = found.length ? found.length + " " + page.dataset.count : page.dataset.none;
          found.forEach(function (doc) {
            var item = el("li");
            var link = el("a");
            link.href = doc.url;
            highlight(link, doc.title, terms);
            var snippet = el("p");
            var lower = fold(doc.text);
            var hits = terms.map(function (t) { return lower.indexOf(t); }).filter(function (i) { return i >= 0; });
            var at = hits.length ? Math.min.apply(null, hits) : 0;
            var start = Math.max(0, at - 40);
            var piece = doc.text.slice(start, start + 160);
            highlight(snippet, (start ? "\u2026" : "") + piece + (start + 160 < doc.text.length ? "\u2026" : ""), terms);
            item.appendChild(link);
            item.appendChild(snippet);
            results.appendChild(item);
          });
        })
        .catch(function () { status.textContent = page.dataset.error; });
    }
  }
})();
