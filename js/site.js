/* ===================================================================
   VOYAGE TOURS & TRAVELS - INTERACTIVE SITE ENGINE (site.js)
   =================================================================== */

(function () {
    "use strict";

    // Toast notification helper
    window.showToast = function (msg, iconClass) {
        var toast = document.getElementById("voyageToast");
        if (!toast) {
            toast = document.createElement("div");
            toast.id = "voyageToast";
            toast.className = "toast-notification";
            document.body.appendChild(toast);
        }
        var ic = iconClass || "fa-check-circle";
        toast.innerHTML = '<i class="fa-solid ' + ic + '" style="color:#fbbf24;"></i> <span>' + msg + '</span>';
        toast.classList.add("show");
        clearTimeout(window.__toastTimer);
        window.__toastTimer = setTimeout(function () {
            toast.classList.remove("show");
        }, 2800);
    };

    // Copy promo code
    window.copyPromoCode = function (code) {
        if (!code) return;
        if (navigator.clipboard && navigator.clipboard.writeText) {
            navigator.clipboard.writeText(code).then(function () {
                showToast('Promo code "' + code + '" copied! Paste it at booking checkout.', 'fa-ticket');
            }).catch(function () {
                fallbackCopy(code);
            });
        } else {
            fallbackCopy(code);
        }
    };

    function fallbackCopy(text) {
        var ta = document.createElement("textarea");
        ta.value = text;
        ta.style.position = "fixed";
        ta.style.opacity = "0";
        document.body.appendChild(ta);
        ta.select();
        try { document.execCommand("copy"); } catch (e) { }
        document.body.removeChild(ta);
        showToast('Promo code "' + text + '" copied!', 'fa-ticket');
    }

    // Mobile nav toggle
    window.toggleMobileNav = function () {
        var nav = document.getElementById("mainNavMenu");
        if (nav) nav.classList.toggle("show");
    };

    // Sticky header shadow + scroll-to-top visibility
    window.addEventListener("scroll", function () {
        var header = document.querySelector(".site-header");
        var topBtn = document.getElementById("btnScrollTop");
        if (header) {
            if (window.scrollY > 30) header.classList.add("scrolled");
            else header.classList.remove("scrolled");
        }
        if (topBtn) {
            if (window.scrollY > 380) topBtn.classList.add("visible");
            else topBtn.classList.remove("visible");
        }
    });

    window.scrollToTop = function () {
        window.scrollTo({ top: 0, behavior: "smooth" });
    };

    // =========================================================================
    // WISHLIST (localStorage backed)
    // =========================================================================
    var WL_KEY = "voyage_wishlist_v1";

    function getWishlist() {
        try {
            var raw = localStorage.getItem(WL_KEY);
            return raw ? JSON.parse(raw) : [];
        } catch (e) {
            return [];
        }
    }

    function saveWishlist(list) {
        try {
            localStorage.setItem(WL_KEY, JSON.stringify(list));
        } catch (e) { }
        updateWishlistUI();
    }

    window.toggleWishlist = function (btn, event) {
        if (event) {
            event.preventDefault();
            event.stopPropagation();
        }
        var id = btn.getAttribute("data-id");
        var name = btn.getAttribute("data-name");
        var price = btn.getAttribute("data-price");
        var img = btn.getAttribute("data-img");
        if (!id) return;

        var list = getWishlist();
        var idx = -1;
        for (var i = 0; i < list.length; i++) {
            if (String(list[i].id) === String(id)) { idx = i; break; }
        }
        if (idx >= 0) {
            list.splice(idx, 1);
            showToast('Removed "' + name + '" from saved tours.', 'fa-heart-crack');
        } else {
            list.push({ id: id, name: name, price: price, img: img });
            showToast('Saved "' + name + '" to your wishlist!', 'fa-heart');
        }
        saveWishlist(list);
    };

    window.removeWishlistItem = function (id) {
        var list = getWishlist().filter(function (x) { return String(x.id) !== String(id); });
        saveWishlist(list);
        renderWishlistDrawer();
    };

    window.openWishlistDrawer = function () {
        renderWishlistDrawer();
        var bd = document.getElementById("wishlistBackdrop");
        var dr = document.getElementById("wishlistDrawer");
        if (bd) bd.classList.add("open");
        if (dr) dr.classList.add("open");
    };

    window.closeWishlistDrawer = function () {
        var bd = document.getElementById("wishlistBackdrop");
        var dr = document.getElementById("wishlistDrawer");
        if (bd) bd.classList.remove("open");
        if (dr) dr.classList.remove("open");
    };

    function updateWishlistUI() {
        var list = getWishlist();
        var badge = document.getElementById("navWishlistCount");
        if (badge) {
            badge.textContent = list.length;
            badge.style.display = list.length > 0 ? "flex" : "none";
        }
        var btns = document.querySelectorAll(".wishlist-btn[data-id]");
        for (var i = 0; i < btns.length; i++) {
            var id = btns[i].getAttribute("data-id");
            var saved = list.some(function (x) { return String(x.id) === String(id); });
            if (saved) {
                btns[i].classList.add("saved");
                btns[i].innerHTML = '<i class="fa-solid fa-heart"></i>';
            } else {
                btns[i].classList.remove("saved");
                btns[i].innerHTML = '<i class="fa-regular fa-heart"></i>';
            }
        }
    }

    function escapeHtml(s) {
        return String(s || "").replace(/[&<>"']/g, function (c) {
            return { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c];
        });
    }

    function renderWishlistDrawer() {
        var body = document.getElementById("wishlistDrawerBody");
        if (!body) return;
        var list = getWishlist();
        if (list.length === 0) {
            body.innerHTML = '<div style="text-align:center; padding:50px 16px; color:#64748b;">' +
                '<i class="fa-regular fa-heart" style="font-size:44px; color:#cbd5e1; margin-bottom:14px;"></i>' +
                '<h4 style="color:#0f172a; margin-bottom:6px;">No Saved Tours Yet</h4>' +
                '<p style="font-size:13.5px; margin-bottom:18px;">Tap the heart icon on any destination card to save your favorites here.</p>' +
                '<a href="PR Services.aspx" class="btn-book-now" style="display:inline-flex;">Explore Tours</a>' +
                '</div>';
            return;
        }
        var html = "";
        for (var i = 0; i < list.length; i++) {
            var it = list[i];
            html += '<div class="wishlist-item">' +
                '<img src="' + escapeHtml(it.img) + '" alt="' + escapeHtml(it.name) + '" onerror="this.src=\'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=400&q=80\';" />' +
                '<div class="wishlist-item-info">' +
                '<h4>' + escapeHtml(it.name) + '</h4>' +
                '<span>' + escapeHtml(it.price) + '</span>' +
                '<div style="margin-top:6px; display:flex; gap:8px;">' +
                '<a href="TourDetails.aspx?id=' + encodeURIComponent(it.id) + '" class="btn-outline-sm" style="padding:4px 10px; font-size:11.5px;">Details</a>' +
                '<a href="PR_Booking.aspx?tour=' + encodeURIComponent(it.name) + '" class="btn-book-now" style="padding:4px 10px; font-size:11.5px;">Book</a>' +
                '</div>' +
                '</div>' +
                '<button type="button" onclick="removeWishlistItem(\'' + escapeHtml(it.id) + '\')" style="background:none; border:none; color:#94a3b8; cursor:pointer; font-size:16px;" title="Remove"><i class="fa-solid fa-trash"></i></button>' +
                '</div>';
        }
        body.innerHTML = html;
    }

    // =========================================================================
    // HERO CAROUSEL
    // =========================================================================
    function initHeroCarousel() {
        var slides = document.querySelectorAll(".hero-slide");
        var dotsWrap = document.getElementById("heroDots");
        if (slides.length <= 1) {
            if (slides.length === 1) slides[0].classList.add("active");
            return;
        }
        var current = 0;
        var timer = null;

        if (dotsWrap) {
            dotsWrap.innerHTML = "";
            for (var i = 0; i < slides.length; i++) {
                (function (idx) {
                    var dot = document.createElement("button");
                    dot.type = "button";
                    dot.className = "hero-dot" + (idx === 0 ? " active" : "");
                    dot.setAttribute("aria-label", "Slide " + (idx + 1));
                    dot.onclick = function () { goTo(idx); };
                    dotsWrap.appendChild(dot);
                })(i);
            }
        }

        function goTo(idx) {
            slides[current].classList.remove("active");
            var dots = document.querySelectorAll(".hero-dot");
            if (dots[current]) dots[current].classList.remove("active");
            current = (idx + slides.length) % slides.length;
            slides[current].classList.add("active");
            if (dots[current]) dots[current].classList.add("active");
            resetTimer();
        }

        function resetTimer() {
            clearInterval(timer);
            timer = setInterval(function () { goTo(current + 1); }, 5800);
        }

        window.heroNextSlide = function () { goTo(current + 1); };
        window.heroPrevSlide = function () { goTo(current - 1); };
        resetTimer();
    }

    // =========================================================================
    // SCROLL REVEAL & ANIMATED COUNTERS
    // =========================================================================
    function initRevealAndCounters() {
        var reveals = document.querySelectorAll(".reveal");
        var counters = document.querySelectorAll(".counter-num[data-target]");

        if ("IntersectionObserver" in window) {
            var revObs = new IntersectionObserver(function (entries) {
                entries.forEach(function (entry) {
                    if (entry.isIntersecting) {
                        entry.target.classList.add("visible");
                        revObs.unobserve(entry.target);
                    }
                });
            }, { threshold: 0.12 });
            reveals.forEach(function (el) { revObs.observe(el); });

            var cntObs = new IntersectionObserver(function (entries) {
                entries.forEach(function (entry) {
                    if (entry.isIntersecting) {
                        animateCounter(entry.target);
                        cntObs.unobserve(entry.target);
                    }
                });
            }, { threshold: 0.25 });
            counters.forEach(function (el) { cntObs.observe(el); });
        } else {
            reveals.forEach(function (el) { el.classList.add("visible"); });
            counters.forEach(function (el) {
                el.textContent = el.getAttribute("data-target") + (el.getAttribute("data-suffix") || "");
            });
        }
    }

    function animateCounter(el) {
        var target = parseFloat(el.getAttribute("data-target")) || 0;
        var suffix = el.getAttribute("data-suffix") || "";
        var decimals = parseInt(el.getAttribute("data-decimals") || "0", 10);
        var duration = 1400;
        var start = performance.now();
        function step(now) {
            var progress = Math.min((now - start) / duration, 1);
            var eased = 1 - Math.pow(1 - progress, 3);
            var val = target * eased;
            el.textContent = decimals > 0 ? val.toFixed(decimals) + suffix : Math.round(val).toLocaleString("en-IN") + suffix;
            if (progress < 1) requestAnimationFrame(step);
        }
        requestAnimationFrame(step);
    }

    document.addEventListener("DOMContentLoaded", function () {
        updateWishlistUI();
        initHeroCarousel();
        initRevealAndCounters();
    });
})();
