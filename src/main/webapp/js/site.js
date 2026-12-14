(function () {
  "use strict";

  var reduceMotion = window.matchMedia("(prefers-reduced-motion: reduce)");
  var finePointer = window.matchMedia("(pointer: fine)");
  var header = document.querySelector(".c-header");
  var progress = document.querySelector("[data-progress]");
  var hero = document.querySelector("[data-hero]");
  var tide = document.querySelector("[data-tide]");
  var tideSteps = tide ? Array.prototype.slice.call(tide.querySelectorAll(".c-tide__steps p")) : [];
  var scrollQueued = false;

  function clamp(value, min, max) {
    return Math.min(max, Math.max(min, value));
  }

  function updateScroll() {
    scrollQueued = false;
    var y = window.scrollY || window.pageYOffset || 0;

    if (header) {
      header.classList.toggle("is-scrolled", y > 24);
    }

    if (progress) {
      var doc = document.documentElement;
      var max = doc.scrollHeight - window.innerHeight;
      progress.style.transform = "scaleX(" + (max > 0 ? clamp(y / max, 0, 1) : 0).toFixed(4) + ")";
    }

    if (hero && !reduceMotion.matches) {
      var heroHeight = hero.offsetHeight || 1;
      hero.style.setProperty("--scroll", clamp(y / heroHeight, 0, 1).toFixed(3));
    }

    if (tide && !reduceMotion.matches) {
      var rect = tide.getBoundingClientRect();
      var travel = rect.height - window.innerHeight;
      var p = travel > 0 ? clamp(-rect.top / travel, 0, 1) : 0;
      tide.style.setProperty("--p", p.toFixed(3));
      if (tide.classList.contains("is-armed")) {
        tideSteps.forEach(function (step, index) {
          step.classList.toggle("is-lit", p >= index / (tideSteps.length + 1) + 0.06);
        });
      }
    }
  }

  function requestScrollUpdate() {
    if (!scrollQueued) {
      scrollQueued = true;
      window.requestAnimationFrame(updateScroll);
    }
  }

  window.addEventListener("scroll", requestScrollUpdate, { passive: true });
  window.addEventListener("resize", requestScrollUpdate, { passive: true });
  updateScroll();

  /* Reveal on entry ------------------------------------------------------- */

  var revealItems = Array.prototype.slice.call(document.querySelectorAll("[data-reveal]"));

  document.querySelectorAll("[data-stagger]").forEach(function (group) {
    Array.prototype.slice.call(group.children).forEach(function (child, index) {
      if (child.hasAttribute("data-reveal")) {
        child.style.setProperty("--reveal-delay", index * 90 + "ms");
      }
    });
  });

  revealItems.forEach(function (item) {
    var delay = item.getAttribute("data-reveal-delay");
    if (delay) {
      item.style.setProperty("--reveal-delay", delay + "ms");
    }
  });

  if ("IntersectionObserver" in window) {
    var revealObserver = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (entry.isIntersecting) {
          entry.target.classList.add("is-revealed");
          revealObserver.unobserve(entry.target);
        }
      });
    }, { rootMargin: "0px 0px -6% 0px", threshold: 0.08 });

    revealItems.forEach(function (item) {
      revealObserver.observe(item);
    });
  } else {
    revealItems.forEach(function (item) {
      item.classList.add("is-revealed");
    });
  }

  /* Counters -------------------------------------------------------------- */

  function parseNumber(text) {
    var match = text.match(/-?[0-9][0-9,]*(?:\.[0-9]+)?/);
    if (!match) {
      return null;
    }
    var raw = match[0].replace(/,/g, "");
    var value = Number.parseFloat(raw);
    if (!Number.isFinite(value)) {
      return null;
    }
    var decimals = raw.indexOf(".") >= 0 ? raw.split(".")[1].length : 0;
    return {
      value: value,
      decimals: decimals,
      start: match.index,
      end: match.index + match[0].length
    };
  }

  function groupDigits(text) {
    var parts = text.split(".");
    var whole = parts[0];
    var sign = "";
    if (whole.charAt(0) === "-") {
      sign = "-";
      whole = whole.slice(1);
    }
    whole = whole.replace(/\B(?=([0-9]{3})+(?!\d))/g, ",");
    return sign + whole + (parts.length > 1 ? "." + parts[1] : "");
  }

  function animateCounter(element) {
    if (element.getAttribute("data-counted") === "true") {
      return;
    }
    element.setAttribute("data-counted", "true");

    var original = element.textContent.trim();
    var parsed = parseNumber(original);
    if (!parsed || reduceMotion.matches) {
      return;
    }

    var prefix = original.slice(0, parsed.start);
    var suffix = original.slice(parsed.end);
    var target = parsed.value;
    var decimals = parsed.decimals;
    var started = 0;
    var duration = 1500;

    function draw(value) {
      element.textContent = prefix + groupDigits(value.toFixed(decimals)) + suffix;
    }

    function frame(now) {
      if (!started) {
        started = now;
      }
      var t = clamp((now - started) / duration, 0, 1);
      var eased = 1 - Math.pow(1 - t, 4);
      draw(target * eased);
      if (t < 1) {
        window.requestAnimationFrame(frame);
      } else {
        draw(target);
      }
    }

    window.requestAnimationFrame(frame);
  }

  var counters = Array.prototype.slice.call(document.querySelectorAll("[data-count]"));

  if ("IntersectionObserver" in window && counters.length) {
    var counterObserver = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (entry.isIntersecting) {
          animateCounter(entry.target);
          counterObserver.unobserve(entry.target);
        }
      });
    }, { threshold: 0.5 });
    counters.forEach(function (counter) {
      counterObserver.observe(counter);
    });
  } else {
    counters.forEach(animateCounter);
  }

  /* Tide chapter --------------------------------------------------------- */

  if (tide && !reduceMotion.matches) {
    tide.classList.add("is-armed");
    requestScrollUpdate();
  }

  /* Menu ----------------------------------------------------------------- */

  var menu = document.querySelector("[data-menu]");
  var menuOpen = document.querySelector("[data-menu-open]");
  var menuClose = document.querySelector("[data-menu-close]");

  function openMenu() {
    if (!menu) {
      return;
    }
    if (typeof menu.showModal === "function") {
      menu.showModal();
    } else {
      menu.setAttribute("open", "open");
    }
    document.body.style.overflow = "hidden";
    if (menuOpen) {
      menuOpen.setAttribute("aria-expanded", "true");
    }
    (menuClose || menu).focus({ preventScroll: true });
  }

  function closeMenu() {
    if (!menu) {
      return;
    }
    if (typeof menu.close === "function") {
      menu.close();
    } else {
      menu.removeAttribute("open");
    }
    document.body.style.overflow = "";
    if (menuOpen) {
      menuOpen.setAttribute("aria-expanded", "false");
      menuOpen.focus({ preventScroll: true });
    }
  }

  if (menuOpen) {
    menuOpen.addEventListener("click", openMenu);
  }

  if (menuClose) {
    menuClose.addEventListener("click", closeMenu);
  }

  if (menu) {
    menu.addEventListener("click", function (event) {
      if (event.target === menu) {
        closeMenu();
      }
    });
    menu.addEventListener("close", function () {
      document.body.style.overflow = "";
      if (menuOpen) {
        menuOpen.setAttribute("aria-expanded", "false");
        menuOpen.focus({ preventScroll: true });
      }
    });
  }

  /* Magnetic buttons ----------------------------------------------------- */

  if (finePointer.matches && !reduceMotion.matches) {
    document.querySelectorAll(".c-button, .c-menu-toggle").forEach(function (button) {
      button.addEventListener("pointermove", function (event) {
        var rect = button.getBoundingClientRect();
        var x = (event.clientX - rect.left) / rect.width;
        var y = (event.clientY - rect.top) / rect.height;
        button.style.transform = "translate3d(" + ((x - 0.5) * 9).toFixed(2) + "px, " + ((y - 0.5) * 7).toFixed(2) + "px, 0)";
        button.style.setProperty("--mx", (x * 100).toFixed(1) + "%");
        button.style.setProperty("--my", (y * 100).toFixed(1) + "%");
      }, { passive: true });
      button.addEventListener("pointerleave", function () {
        button.style.transform = "";
      });
    });
  }

  /* Trailing pointer ring ------------------------------------------------ */

  if (finePointer.matches && !reduceMotion.matches) {
    var ring = document.createElement("div");
    ring.className = "c-cursor";
    ring.setAttribute("aria-hidden", "true");
    document.body.appendChild(ring);

    var targetX = -200;
    var targetY = -200;
    var currentX = targetX;
    var currentY = targetY;

    document.addEventListener("pointermove", function (event) {
      targetX = event.clientX;
      targetY = event.clientY;
      ring.classList.add("is-visible");
      if (event.target instanceof Element) {
        var interactive = event.target.closest("a, button, input, textarea, select, summary");
        ring.classList.toggle("is-active", Boolean(interactive));
      }
    }, { passive: true });

    document.addEventListener("pointerdown", function () {
      ring.classList.add("is-down");
    });

    document.addEventListener("pointerup", function () {
      ring.classList.remove("is-down");
    });

    document.documentElement.addEventListener("pointerleave", function () {
      ring.classList.remove("is-visible");
    });

    function trail() {
      currentX += (targetX - currentX) * 0.18;
      currentY += (targetY - currentY) * 0.18;
      ring.style.transform = "translate3d(" + currentX.toFixed(2) + "px, " + currentY.toFixed(2) + "px, 0)";
      window.requestAnimationFrame(trail);
    }

    window.requestAnimationFrame(trail);
  }
})();
