<%@ Page Title="Photo Gallery - Pack your Bags" Language="C#" MasterPageFile="~/MasterPage3.master" AutoEventWireup="true" CodeFile="PR Galary.aspx.cs" Inherits="PR_Galary" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .lightbox-modal {
            display: none;
            position: fixed;
            z-index: 9999;
            inset: 0;
            background: rgba(7, 20, 38, 0.94);
            backdrop-filter: blur(8px);
            align-items: center;
            justify-content: center;
            padding: 24px;
        }
        .lightbox-content { max-width: 960px; width: 100%; text-align: center; position: relative; }
        .lightbox-content img { max-width: 100%; max-height: 70vh; border-radius: var(--radius-md); box-shadow: 0 24px 60px rgba(0,0,0,0.6); }
        .lightbox-caption { color: #ffffff; margin-top: 16px; }
        .lightbox-close {
            position: absolute; top: -44px; right: 0;
            color: #ffffff; font-size: 32px; cursor: pointer; background: none; border: none;
        }
        .lb-nav {
            position: fixed; top: 50%; transform: translateY(-50%);
            width: 48px; height: 48px; border-radius: 50%;
            background: rgba(255,255,255,0.16); color: #fff;
            border: 1px solid rgba(255,255,255,0.3); font-size: 18px;
            cursor: pointer; transition: var(--transition);
        }
        .lb-nav:hover { background: var(--accent); color: var(--dark); }
        .lb-prev { left: 24px; }
        .lb-next { right: 24px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="page-banner">
        <h1>Wanderlust Photo Gallery</h1>
        <p>Explore stunning captures from our travelers across mountains, tropical coasts, adventure valleys, and heritage spots.</p>
        <div class="breadcrumbs">
            <a href="PR HomePage.aspx">Home</a> &bull; <span>Photo Gallery</span>
        </div>
    </div>

    <div class="category-tabs" id="galCatTabs">
        <button type="button" class="cat-tab active" onclick="filterGallery(this, 'all')"><i class="fa-solid fa-images"></i> All Photos</button>
        <asp:Repeater ID="rptGalCats" runat="server">
            <ItemTemplate>
                <button type="button" class="cat-tab" onclick="filterGallery(this, '<%# DbHelper.SafeJs(Eval("category")) %>')">
                    <%# DbHelper.SafeHtml(Eval("category")) %>
                </button>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <div class="gallery-grid" id="galleryGrid">
        <asp:Repeater ID="rptGallery" runat="server">
            <ItemTemplate>
                <div class="gallery-card reveal visible"
                     data-category='<%# DbHelper.SafeAttr(Eval("category")) %>'
                     data-src='<%# DbHelper.SafeAttr(DbHelper.ResolveImageUrl(Eval("img"))) %>'
                     data-title='<%# DbHelper.SafeAttr(Eval("gn")) %>'
                     data-desc='<%# DbHelper.SafeAttr(Eval("gd")) %>'
                     onclick="openLightboxByCard(this)">
                    <div class="gallery-card-img">
                        <img src='<%# DbHelper.ResolveImageUrl(Eval("img")) %>' alt='<%# DbHelper.SafeAttr(Eval("gn")) %>' onerror="this.src='https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80';" />
                        <span class="gallery-cat-badge"><%# DbHelper.SafeHtml(Eval("category")) %></span>
                        <div class="gallery-zoom-overlay"><i class="fa-solid fa-magnifying-glass-plus"></i></div>
                    </div>
                    <div class="gallery-info">
                        <h4><%# DbHelper.SafeHtml(Eval("gn")) %></h4>
                        <p><%# DbHelper.SafeHtml(Eval("gd")) %></p>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <!-- Interactive Keyboard-Enabled Lightbox -->
    <div id="lightboxModal" class="lightbox-modal" onclick="closeLightbox()">
        <button type="button" class="lb-nav lb-prev" onclick="event.stopPropagation(); stepLightbox(-1);"><i class="fa-solid fa-chevron-left"></i></button>
        <div class="lightbox-content" onclick="event.stopPropagation()">
            <button type="button" class="lightbox-close" onclick="closeLightbox()">&times;</button>
            <img id="lightboxImg" src="" alt="Enlarged view" />
            <div id="lightboxCaption" class="lightbox-caption"></div>
        </div>
        <button type="button" class="lb-nav lb-next" onclick="event.stopPropagation(); stepLightbox(1);"><i class="fa-solid fa-chevron-right"></i></button>
    </div>

    <script type="text/javascript">
        var lbIndex = 0;
        var lbItems = [];

        function getVisibleCards() {
            var all = document.querySelectorAll("#galleryGrid .gallery-card");
            var arr = [];
            for (var i = 0; i < all.length; i++) {
                if (all[i].style.display !== "none") arr.push(all[i]);
            }
            return arr;
        }

        function filterGallery(btn, cat) {
            var tabs = document.querySelectorAll("#galCatTabs .cat-tab");
            for (var i = 0; i < tabs.length; i++) tabs[i].classList.remove("active");
            btn.classList.add("active");
            var cards = document.querySelectorAll("#galleryGrid .gallery-card");
            for (var j = 0; j < cards.length; j++) {
                var c = cards[j].getAttribute("data-category") || "";
                cards[j].style.display = (cat === "all" || c.toLowerCase() === cat.toLowerCase()) ? "block" : "none";
            }
        }

        function openLightboxByCard(card) {
            lbItems = getVisibleCards();
            lbIndex = lbItems.indexOf(card);
            if (lbIndex < 0) lbIndex = 0;
            renderLightbox();
            document.getElementById("lightboxModal").style.display = "flex";
        }

        function renderLightbox() {
            if (!lbItems.length) return;
            var c = lbItems[lbIndex];
            document.getElementById("lightboxImg").src = c.getAttribute("data-src");
            var cap = document.getElementById("lightboxCaption");
            cap.innerHTML = "";
            var h = document.createElement("h3");
            h.style.marginBottom = "6px";
            h.textContent = c.getAttribute("data-title") || "";
            var p = document.createElement("p");
            p.style.color = "#cbd5e1";
            p.style.fontSize = "14px";
            p.textContent = c.getAttribute("data-desc") || "";
            cap.appendChild(h);
            cap.appendChild(p);
        }

        function stepLightbox(dir) {
            if (!lbItems.length) return;
            lbIndex = (lbIndex + dir + lbItems.length) % lbItems.length;
            renderLightbox();
        }

        function closeLightbox() {
            document.getElementById("lightboxModal").style.display = "none";
        }

        document.addEventListener("keydown", function (e) {
            var m = document.getElementById("lightboxModal");
            if (m && m.style.display === "flex") {
                if (e.key === "Escape") closeLightbox();
                if (e.key === "ArrowRight") stepLightbox(1);
                if (e.key === "ArrowLeft") stepLightbox(-1);
            }
        });
    </script>
</asp:Content>
