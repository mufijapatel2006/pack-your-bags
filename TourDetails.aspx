<%@ Page Title="Tour Details - Pack your Bags" Language="C#" MasterPageFile="~/MasterPage3.master" AutoEventWireup="true" CodeFile="TourDetails.aspx.cs" Inherits="TourDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .detail-hero {
            position: relative;
            height: 440px;
            background-size: cover;
            background-position: center;
            display: flex;
            align-items: flex-end;
            color: #fff;
            overflow: hidden;
        }
        .detail-hero-overlay {
            position: absolute;
            inset: 0;
            background: linear-gradient(to top, rgba(7, 25, 48, 0.92) 0%, rgba(7, 25, 48, 0.35) 60%, rgba(7, 25, 48, 0.2) 100%);
        }
        .detail-hero-inner {
            position: relative; z-index: 2;
            max-width: 1240px; width: 100%; margin: 0 auto; padding: 36px 24px;
        }
        .detail-layout {
            max-width: 1240px; margin: 36px auto 72px; padding: 0 20px;
            display: grid; grid-template-columns: 1fr 370px; gap: 32px; align-items: start;
        }
        .detail-card {
            background: #fff; border-radius: var(--radius-lg); padding: 30px;
            border: 1px solid var(--border); box-shadow: var(--shadow-sm); margin-bottom: 24px;
        }
        .detail-card h2 {
            font-size: 21px; font-weight: 800; color: var(--dark);
            margin-bottom: 16px; display: flex; align-items: center; gap: 10px;
        }
        .detail-card h2 i { color: var(--primary); }
        .itinerary-item {
            display: flex; gap: 16px; padding: 14px 0;
            border-bottom: 1px solid #f1f5f9; align-items: flex-start;
        }
        .itinerary-item:last-child { border-bottom: none; }
        .day-badge {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
            color: #fff; font-size: 12px; font-weight: 800;
            padding: 6px 12px; border-radius: 8px; white-space: nowrap; flex-shrink: 0;
        }
        .inc-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(190px, 1fr)); gap: 12px; }
        .inc-box {
            background: #ecfdf5; border: 1px solid #a7f3d0; color: #065f46;
            padding: 10px 14px; border-radius: 10px; font-size: 13.5px; font-weight: 700;
            display: flex; align-items: center; gap: 8px;
        }
        .mini-hotel-card {
            display: flex; gap: 16px; border: 1px solid var(--border); border-radius: 12px;
            padding: 12px; margin-bottom: 12px; align-items: center;
        }
        .mini-hotel-card img { width: 96px; height: 76px; object-fit: cover; border-radius: 8px; flex-shrink: 0; }
        @media (max-width: 960px) { .detail-layout { grid-template-columns: 1fr; } .detail-hero { height: 340px; } }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:Panel ID="pnlNotFound" runat="server" Visible="false" style="text-align:center; padding:100px 20px;">
        <i class="fa-solid fa-map-location-dot" style="font-size:56px; color:#cbd5e1; margin-bottom:16px;"></i>
        <h2 style="font-size:28px; color:var(--dark); margin-bottom:10px;">Tour Package Not Found</h2>
        <p style="color:var(--text-soft); margin-bottom:24px;">The tour you're looking for may have been removed or updated.</p>
        <a href="PR Services.aspx" class="btn-primary-hero">Browse All Tour Packages</a>
    </asp:Panel>

    <asp:Panel ID="pnlTour" runat="server">
        <!-- Full Bleed Hero -->
        <section class="detail-hero" style='background-image: url("<%: TourImage %>");'>
            <div class="detail-hero-overlay"></div>
            <div class="detail-hero-inner">
                <div style="display:flex; gap:10px; flex-wrap:wrap; margin-bottom:14px;">
                    <span class="hero-tag" style="margin:0;"><i class="fa-solid fa-tag"></i> <%: TourCategory %></span>
                    <span class="hero-tag" style="margin:0; border-color:rgba(255,255,255,0.4); color:#fff;"><i class="fa-solid fa-star" style="color:#fbbf24;"></i> <%: TourRating %> / 5</span>
                    <% if (DiscountPct > 0) { %>
                    <span class="tour-discount-badge" style="position:static; font-size:12.5px; padding:6px 14px;"><%: DiscountPct %>% LIMITED DISCOUNT</span>
                    <% } %>
                </div>
                <h1 style="font-family:'Playfair Display',Georgia,serif; font-size:44px; font-weight:700; margin-bottom:10px;"><%: TourName %></h1>
                <div style="display:flex; gap:22px; flex-wrap:wrap; font-size:14.5px; color:#e2e8f0;">
                    <span><i class="fa-solid fa-plane-departure" style="color:#fbbf24;"></i> Ex: <%: TourDept %></span>
                    <span><i class="fa-regular fa-clock" style="color:#fbbf24;"></i> <%: TourDuration %></span>
                    <span><i class="fa-regular fa-calendar" style="color:#fbbf24;"></i> <%: TourFDate %> - <%: TourTDate %></span>
                    <span><i class="fa-solid fa-sun" style="color:#fbbf24;"></i> Best Season: <%: TourSeason %></span>
                </div>
            </div>
        </section>

        <!-- Main Layout -->
        <div class="detail-layout">
            <div>
                <div class="detail-card">
                    <h2><i class="fa-solid fa-circle-info"></i> Overview &amp; Highlights</h2>
                    <p style="font-size:15px; color:var(--dark-muted); line-height:1.8; white-space:pre-line;"><%: TourDesc %></p>
                </div>

                <div class="detail-card">
                    <h2><i class="fa-solid fa-circle-check"></i> What's Included</h2>
                    <div class="inc-grid">
                        <asp:Literal ID="litInclusions" runat="server" />
                    </div>
                </div>

                <asp:Panel ID="pnlItinerary" runat="server" CssClass="detail-card">
                    <h2><i class="fa-solid fa-route"></i> Day-by-Day Itinerary</h2>
                    <asp:Literal ID="litItinerary" runat="server" />
                </asp:Panel>

                <asp:Panel ID="pnlPartnerHotels" runat="server" CssClass="detail-card" Visible="false">
                    <h2><i class="fa-solid fa-hotel"></i> Recommended Partner Stays</h2>
                    <asp:Repeater ID="rptLinkedHotels" runat="server">
                        <ItemTemplate>
                            <div class="mini-hotel-card">
                                <img src='<%# DbHelper.ResolveImageUrl(Eval("image_url")) %>' alt='<%# DbHelper.SafeAttr(Eval("name")) %>' />
                                <div style="flex:1;">
                                    <div class="stars-row" style="margin-bottom:2px; font-size:12px;"><%# DbHelper.RenderStarsHtml(Eval("star_rating")) %></div>
                                    <h4 style="font-size:15.5px; color:var(--dark);"><%# DbHelper.SafeHtml(Eval("name")) %></h4>
                                    <span style="font-size:12.5px; color:var(--text-soft);"><i class="fa-solid fa-location-dot"></i> <%# DbHelper.SafeHtml(Eval("location")) %> &bull; <%# DbHelper.FormatCurrency(Eval("price_per_night")) %>/night</span>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </asp:Panel>
            </div>

            <!-- Sticky Booking Sidebar -->
            <aside class="booking-sidebar">
                <div class="fare-summary-card">
                    <span class="tour-price-label">Starting Price Per Adult</span>
                    <div style="display:flex; align-items:baseline; gap:10px; margin:6px 0 18px;">
                        <span style="font-size:32px; font-weight:800; color:var(--primary-dark);"><%: FinalPriceStr %></span>
                        <% if (DiscountPct > 0) { %>
                        <span style="font-size:16px; color:#94a3b8; text-decoration:line-through;"><%: OriginalPriceStr %></span>
                        <% } %>
                    </div>

                    <div class="fare-row"><span><i class="fa-regular fa-clock"></i> Duration</span><b><%: TourDuration %></b></div>
                    <div class="fare-row"><span><i class="fa-solid fa-plane-departure"></i> Departure</span><b><%: TourDept %></b></div>
                    <div class="fare-row"><span><i class="fa-solid fa-chair"></i> Group Capacity</span><b><%: MaxSeats %> Seats</b></div>
                    <div class="fare-row"><span><i class="fa-solid fa-child"></i> Child Fare</span><b style="color:var(--teal);">50% OFF</b></div>

                    <a href='PR_Booking.aspx?tour=<%: Server.UrlEncode(TourName) %>' class="btn-submit-booking" style="display:block; text-align:center; text-decoration:none; margin-top:20px;">
                        <i class="fa-solid fa-ticket"></i> Book This Package Now
                    </a>

                    <button type="button" class="btn-outline-sm wishlist-btn" style="position:static; width:100%; height:44px; border-radius:10px; margin-top:10px; justify-content:center; box-shadow:none; background:#fff1f2; border-color:#fecdd3; color:#e11d48;"
                        data-id="<%: TourId %>"
                        data-name="<%: DbHelper.SafeAttr(TourName) %>"
                        data-price="<%: DbHelper.SafeAttr(FinalPriceStr) %>"
                        data-img="<%: DbHelper.SafeAttr(TourImage) %>"
                        onclick="toggleWishlist(this, event)">
                        <i class="fa-regular fa-heart"></i> Save to Wishlist
                    </button>

                    <div style="margin-top:18px; padding-top:14px; border-top:1px solid var(--border); font-size:12.5px; color:var(--text-soft); display:flex; flex-direction:column; gap:8px;">
                        <div><i class="fa-solid fa-circle-check" style="color:var(--success); margin-right:6px;"></i> Instant printable travel voucher</div>
                        <div><i class="fa-solid fa-circle-check" style="color:var(--success); margin-right:6px;"></i> Extra discounts with promo codes</div>
                        <div><i class="fa-solid fa-headset" style="color:var(--primary); margin-right:6px;"></i> 24/7 tour coordinator support</div>
                    </div>
                </div>
            </aside>
        </div>

        <!-- Related Tours -->
        <asp:Panel ID="pnlRelated" runat="server" Visible="false" style="background:#fff; padding:60px 0; border-top:1px solid var(--border);">
            <div class="section-header">
                <span class="section-tag"><i class="fa-solid fa-compass"></i> Keep Exploring</span>
                <h2 class="section-title">Similar Tour Packages</h2>
            </div>
            <div class="packages-grid">
                <asp:Repeater ID="rptRelated" runat="server">
                    <ItemTemplate>
                        <div class="tour-card reveal visible">
                            <div class="tour-image-wrap">
                                <img src='<%# DbHelper.ResolveImageUrl(Eval("img")) %>' alt='<%# DbHelper.SafeAttr(Eval("sn")) %>' />
                                <div class="tour-image-gradient"></div>
                                <div class="tour-price-badge"><%# DbHelper.GetDiscountedPrice(Eval("cost"), Eval("discount_percent")) %></div>
                            </div>
                            <div class="tour-card-body">
                                <span class="tour-location-city"><%# DbHelper.SafeHtml(Eval("dept")) %></span>
                                <h3 class="tour-title"><a href='TourDetails.aspx?id=<%# Eval("si") %>'><%# DbHelper.SafeHtml(Eval("sn")) %></a></h3>
                                <a href='TourDetails.aspx?id=<%# Eval("si") %>' class="btn-book-now" style="margin-top:auto; justify-content:center;">View Tour <i class="fa-solid fa-arrow-right"></i></a>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </asp:Panel>
    </asp:Panel>
</asp:Content>
