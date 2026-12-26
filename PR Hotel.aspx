<%@ Page Title="Luxury Stays & Partner Resorts - Pack your Bags" Language="C#" MasterPageFile="~/MasterPage3.master" AutoEventWireup="true" CodeFile="PR Hotel.aspx.cs" Inherits="PR_Hotel" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .hotels-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 28px;
            max-width: 1280px;
            margin: 0 auto 72px;
            padding: 0 20px;
        }
        .hotel-card {
            background: #ffffff;
            border-radius: var(--radius-md);
            overflow: hidden;
            box-shadow: var(--shadow-md);
            border: 1px solid var(--border);
            transition: var(--transition);
            display: flex;
            flex-direction: column;
        }
        .hotel-card:hover { transform: translateY(-8px); box-shadow: var(--shadow-xl); }
        .hotel-img-wrap { position: relative; height: 225px; overflow: hidden; }
        .hotel-img-wrap img { width: 100%; height: 100%; object-fit: cover; transition: transform 0.5s ease; }
        .hotel-card:hover .hotel-img-wrap img { transform: scale(1.08); }
        .hotel-cat-pill {
            position: absolute; top: 14px; left: 14px;
            background: rgba(15, 23, 42, 0.85); color: #fde68a;
            font-size: 11.5px; font-weight: 700; padding: 5px 12px; border-radius: var(--radius-full);
        }
        .hotel-price-pill {
            position: absolute; bottom: 12px; right: 14px;
            background: linear-gradient(135deg, var(--accent) 0%, var(--accent-warm) 100%);
            color: #fff; font-size: 13.5px; font-weight: 800; padding: 5px 12px; border-radius: var(--radius-full);
        }
        .hotel-body { padding: 22px; display: flex; flex-direction: column; flex: 1; }
        .amenity-chip {
            background: #f1f5f9; color: #334155; font-size: 11.5px; font-weight: 600;
            padding: 4px 10px; border-radius: 6px; display: inline-flex; align-items: center; gap: 4px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="page-banner">
        <h1>Handpicked Luxury Stays &amp; Resorts</h1>
        <p>Verified 4 &amp; 5-star hotels, beachfront villas, heritage estates, and luxury camps curated directly from our hospitality partners.</p>
        <div class="breadcrumbs">
            <a href="PR HomePage.aspx">Home</a> &bull; <span>Hotels &amp; Stays</span>
        </div>
    </div>

    <div class="category-tabs" id="hotelCatTabs">
        <button type="button" class="cat-tab active" onclick="filterHotels(this, 'all')"><i class="fa-solid fa-hotel"></i> All Stays</button>
        <asp:Repeater ID="rptHotelCats" runat="server">
            <ItemTemplate>
                <button type="button" class="cat-tab" onclick="filterHotels(this, '<%# DbHelper.SafeJs(Eval("category")) %>')">
                    <%# DbHelper.SafeHtml(Eval("category")) %>
                </button>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <div class="hotels-grid" id="hotelsGrid">
        <asp:Repeater ID="rptHotels" runat="server">
            <ItemTemplate>
                <div class="hotel-card reveal visible" data-category='<%# DbHelper.SafeAttr(Eval("category")) %>'>
                    <div class="hotel-img-wrap">
                        <img src='<%# DbHelper.ResolveImageUrl(Eval("image_url")) %>' alt='<%# DbHelper.SafeAttr(Eval("name")) %>' onerror="this.src='https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=900&q=80';" />
                        <span class="hotel-cat-pill"><i class="fa-solid fa-gem"></i> <%# DbHelper.SafeHtml(Eval("category")) %></span>
                        <span class="hotel-price-pill"><%# DbHelper.FormatCurrency(Eval("price_per_night")) %> / night</span>
                    </div>
                    <div class="hotel-body">
                        <div class="stars-row" style="margin-bottom:8px; font-size:13.5px;"><%# DbHelper.RenderStarsHtml(Eval("star_rating")) %></div>
                        <h3 style="font-size:20px; font-weight:800; color:var(--dark); margin-bottom:6px;"><%# DbHelper.SafeHtml(Eval("name")) %></h3>
                        <p style="font-size:13px; color:var(--primary); font-weight:700; margin-bottom:10px;">
                            <i class="fa-solid fa-location-dot"></i> <%# DbHelper.SafeHtml(Eval("location")) %>
                        </p>
                        <p style="font-size:13.5px; color:var(--text-soft); line-height:1.6; margin-bottom:14px; flex:1;">
                            <%# DbHelper.SafeHtml(Eval("description")) %>
                        </p>
                        <div style="display:flex; gap:6px; flex-wrap:wrap; margin-bottom:16px;">
                            <%# RenderAmenities(Eval("amenities")) %>
                        </div>
                        <a href='PR_Booking.aspx?tour=<%# Server.UrlEncode(Eval("linked_tour").ToString()) %>' class="btn-book-now" style="width:100%; justify-content:center; padding:11px;">
                            <i class="fa-solid fa-suitcase-rolling"></i> Book With Tour Package
                        </a>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <script type="text/javascript">
        function filterHotels(btn, cat) {
            var tabs = document.querySelectorAll("#hotelCatTabs .cat-tab");
            for (var i = 0; i < tabs.length; i++) tabs[i].classList.remove("active");
            btn.classList.add("active");
            var cards = document.querySelectorAll("#hotelsGrid .hotel-card");
            for (var j = 0; j < cards.length; j++) {
                var c = cards[j].getAttribute("data-category") || "";
                cards[j].style.display = (cat === "all" || c.toLowerCase() === cat.toLowerCase()) ? "flex" : "none";
            }
        }
    </script>
</asp:Content>
