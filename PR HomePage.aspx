<%@ Page Title="Pack your Bags - Discover Your Next Adventure" Language="C#" MasterPageFile="~/MasterPage3.master" AutoEventWireup="true" CodeFile="PR HomePage.aspx.cs" Inherits="PR_HomePage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <!-- Dynamic Cinematic Hero Carousel -->
    <section class="hero-carousel" aria-label="Featured Destinations">
        <asp:Repeater ID="rptHeroSlides" runat="server">
            <ItemTemplate>
                <div class='hero-slide <%# Container.ItemIndex == 0 ? "active" : "" %>'>
                    <div class="hero-slide-bg" style='background-image: url("<%# DbHelper.ResolveImageUrl(Eval("image_url")) %>");'></div>
                    <div class="hero-slide-overlay"></div>
                    <div class="hero-content">
                        <span class="hero-tag"><i class="fa-solid fa-compass"></i> <%# DbHelper.SafeHtml(Eval("tag_text")) %></span>
                        <h1 class="hero-title"><%# DbHelper.SafeHtml(Eval("title")) %></h1>
                        <p class="hero-subtitle"><%# DbHelper.SafeHtml(Eval("subtitle")) %></p>
                        <div class="hero-actions">
                            <a href='<%# DbHelper.SafeAttr(Eval("btn1_url")) %>' class="btn-primary-hero">
                                <i class="fa-solid fa-suitcase-rolling"></i> <%# DbHelper.SafeHtml(Eval("btn1_text")) %>
                            </a>
                            <a href='<%# DbHelper.SafeAttr(Eval("btn2_url")) %>' class="btn-secondary-hero">
                                <i class="fa-solid fa-calendar-check"></i> <%# DbHelper.SafeHtml(Eval("btn2_text")) %>
                            </a>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>

        <button type="button" class="hero-arrow hero-prev" onclick="heroPrevSlide()" aria-label="Previous slide"><i class="fa-solid fa-chevron-left"></i></button>
        <button type="button" class="hero-arrow hero-next" onclick="heroNextSlide()" aria-label="Next slide"><i class="fa-solid fa-chevron-right"></i></button>
        <div class="hero-dots" id="heroDots"></div>
    </section>

    <!-- Floating Glass Search Widget (DB-driven dropdowns) -->
    <div class="search-strip-wrapper">
        <div class="search-strip">
            <div class="search-field">
                <label><i class="fa-solid fa-location-dot"></i> Destination</label>
                <asp:TextBox ID="txtSearchDest" runat="server" placeholder="Where do you want to go?" />
            </div>
            <div class="search-field">
                <label><i class="fa-solid fa-layer-group"></i> Category</label>
                <asp:DropDownList ID="ddlCategory" runat="server" />
            </div>
            <div class="search-field">
                <label><i class="fa-solid fa-plane-departure"></i> Departure City</label>
                <asp:DropDownList ID="ddlDeparture" runat="server" />
            </div>
            <div class="search-field">
                <label><i class="fa-solid fa-sun"></i> Season</label>
                <asp:DropDownList ID="ddlSeason" runat="server">
                    <asp:ListItem Value="" Text="Any Season" />
                    <asp:ListItem Value="Summer" Text="Summer Vacation" />
                    <asp:ListItem Value="Winter" Text="Winter Holidays" />
                    <asp:ListItem Value="Monsoon" Text="Monsoon Getaway" />
                </asp:DropDownList>
            </div>
            <asp:Button ID="btnSearch" runat="server" Text="Search Tours" CssClass="search-btn" OnClick="btnSearch_Click" />
        </div>
    </div>

    <!-- Active Promo Codes Strip (Loaded dynamically from coupons table) -->
    <asp:Panel ID="pnlCoupons" runat="server" style="padding: 20px 0 36px;">
        <div class="coupons-strip">
            <asp:Repeater ID="rptCoupons" runat="server">
                <ItemTemplate>
                    <div class="coupon-card reveal">
                        <div>
                            <div class="coupon-badge"><%# Eval("discount_percent") %>% OFF</div>
                            <div class="coupon-desc"><%# DbHelper.SafeHtml(Eval("description")) %></div>
                            <div class="coupon-exp"><i class="fa-regular fa-clock"></i> Valid till <%# DbHelper.SafeHtml(Eval("expiry_date")) %></div>
                        </div>
                        <button type="button" class="coupon-code-btn" onclick="copyPromoCode('<%# DbHelper.SafeJs(Eval("code")) %>')">
                            <i class="fa-regular fa-copy"></i> <%# DbHelper.SafeHtml(Eval("code")) %>
                        </button>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </asp:Panel>

    <!-- Featured Tour Packages with Live Category Tabs -->
    <section style="background: #ffffff; padding: 68px 0; border-top: 1px solid var(--border); border-bottom: 1px solid var(--border);">
        <div class="section-header reveal">
            <span class="section-tag"><i class="fa-solid fa-fire"></i> Featured Holidays</span>
            <h2 class="section-title">Trending Tour Packages</h2>
            <p class="section-desc">Handcrafted holiday packages across India's most iconic destinations, updated live from our travel desk.</p>
        </div>

        <div class="category-tabs reveal" id="homeCatTabs">
            <button type="button" class="cat-tab active" onclick="filterHomeTours(this, 'all')"><i class="fa-solid fa-border-all"></i> All Tours</button>
            <asp:Repeater ID="rptCategoryTabs" runat="server">
                <ItemTemplate>
                    <button type="button" class="cat-tab" onclick="filterHomeTours(this, '<%# DbHelper.SafeJs(Eval("category")) %>')">
                        <%# DbHelper.SafeHtml(Eval("category")) %>
                    </button>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <div class="packages-grid" id="homePackagesGrid">
            <asp:Repeater ID="rptFeaturedPackages" runat="server">
                <ItemTemplate>
                    <div class="tour-card reveal" data-category='<%# DbHelper.SafeAttr(Eval("category")) %>'>
                        <div class="tour-image-wrap">
                            <img src='<%# DbHelper.ResolveImageUrl(Eval("img")) %>' alt='<%# DbHelper.SafeAttr(Eval("sn")) %>' onerror="this.src='https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80';" />
                            <div class="tour-image-gradient"></div>
                            <div class="tour-badge"><i class="fa-solid fa-tag"></i> <%# DbHelper.SafeHtml(Eval("category")) %></div>
                            <%# DbHelper.HasDiscount(Eval("discount_percent")) ? "<div class='tour-discount-badge'>" + Eval("discount_percent") + "% OFF</div>" : "" %>
                            <button type="button" class="wishlist-btn" title="Save tour"
                                data-id='<%# Eval("si") %>'
                                data-name='<%# DbHelper.SafeAttr(Eval("sn")) %>'
                                data-price='<%# DbHelper.SafeAttr(DbHelper.GetDiscountedPrice(Eval("cost"), Eval("discount_percent"))) %>'
                                data-img='<%# DbHelper.SafeAttr(DbHelper.ResolveImageUrl(Eval("img"))) %>'
                                onclick="toggleWishlist(this, event)">
                                <i class="fa-regular fa-heart"></i>
                            </button>
                            <div class="tour-rating-pill"><i class="fa-solid fa-star"></i> <%# Eval("rating") != DBNull.Value ? Eval("rating") : "4.8" %></div>
                            <div class="tour-price-badge"><%# DbHelper.GetDiscountedPrice(Eval("cost"), Eval("discount_percent")) %></div>
                        </div>

                        <div class="tour-card-body">
                            <div class="tour-meta-top">
                                <span class="tour-location-city"><i class="fa-solid fa-plane-departure"></i> Ex: <%# DbHelper.SafeHtml(Eval("dept")) %></span>
                                <span class="tour-duration-pill"><i class="fa-regular fa-clock"></i> <%# DbHelper.SafeHtml(Eval("duration_text")) %></span>
                            </div>
                            <h3 class="tour-title">
                                <a href='TourDetails.aspx?id=<%# Eval("si") %>'><%# DbHelper.SafeHtml(Eval("sn")) %></a>
                            </h3>
                            <p class="tour-desc"><%# DbHelper.SafeHtml(Eval("sd")) %></p>

                            <div class="inclusions-list">
                                <%# RenderInclusions(Eval("inclusions"), 3) %>
                            </div>

                            <div class="tour-meta-row">
                                <div class="tour-meta-item"><i class="fa-regular fa-calendar"></i> <%# DbHelper.SafeHtml(Eval("fdate")) %></div>
                                <div class="tour-meta-item"><i class="fa-solid fa-sun"></i> <%# DbHelper.SafeHtml(Eval("season")) %></div>
                            </div>

                            <div class="tour-card-footer">
                                <div class="tour-price-display">
                                    <span class="tour-price-label">Per person</span>
                                    <%# DbHelper.HasDiscount(Eval("discount_percent")) ? "<span class='tour-price-old'>" + DbHelper.FormatCurrency(Eval("cost")) + "</span>" : "" %>
                                    <span class="tour-price-amount"><%# DbHelper.GetDiscountedPrice(Eval("cost"), Eval("discount_percent")) %></span>
                                </div>
                                <div class="card-btn-row">
                                    <a href='TourDetails.aspx?id=<%# Eval("si") %>' class="btn-outline-sm">Details</a>
                                    <a href='PR_Booking.aspx?tour=<%# Server.UrlEncode(Eval("sn").ToString()) %>' class="btn-book-now">
                                        Book <i class="fa-solid fa-arrow-right"></i>
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <div style="text-align: center; margin-top: 46px;">
            <a href="PR Services.aspx" class="btn-primary-hero">
                <i class="fa-solid fa-compass"></i> Explore All <%: totalPackages %> Packages
            </a>
        </div>
    </section>

    <!-- Value Propositions -->
    <section style="padding: 68px 0 36px;">
        <div class="section-header reveal">
            <span class="section-tag"><i class="fa-solid fa-award"></i> Why Travel With Us</span>
            <h2 class="section-title">Crafting Unmatched Journeys With Care</h2>
            <p class="section-desc">We handle planning, transport, verified luxury stays, and expert itineraries so you only focus on memories.</p>
        </div>

        <div class="features-grid">
            <div class="feature-card reveal">
                <div class="feature-icon-wrapper feature-icon-1"><i class="fa-solid fa-map-location-dot"></i></div>
                <h3>Curated Itineraries</h3>
                <p>Balanced day-by-day plans blending iconic sights, culture, thrill, and peaceful leisure.</p>
            </div>
            <div class="feature-card reveal">
                <div class="feature-icon-wrapper feature-icon-2"><i class="fa-solid fa-hotel"></i></div>
                <h3>Verified Luxury Stays</h3>
                <p>Handpicked 4 &amp; 5-star hotels, resorts, and heritage villas inspected for comfort and safety.</p>
            </div>
            <div class="feature-card reveal">
                <div class="feature-icon-wrapper feature-icon-3"><i class="fa-solid fa-tags"></i></div>
                <h3>Transparent Savings</h3>
                <p>Upfront pricing with zero hidden fees, 50% child discounts, and instant promo codes.</p>
            </div>
            <div class="feature-card reveal">
                <div class="feature-icon-wrapper feature-icon-4"><i class="fa-solid fa-headset"></i></div>
                <h3>24/7 Trip Concierge</h3>
                <p>Dedicated coordinators reachable by phone or WhatsApp before, during, and after your trip.</p>
            </div>
        </div>
    </section>

    <!-- Dynamic Travel Statistics -->
    <section class="stats-section">
        <div class="stats-grid">
            <div class="stat-item">
                <i class="fa-solid fa-suitcase-rolling"></i>
                <h3><span class="counter-num" data-target="<%: totalPackages %>" data-suffix="+">0</span></h3>
                <p>Live Tour Packages</p>
            </div>
            <div class="stat-item">
                <i class="fa-solid fa-hotel"></i>
                <h3><span class="counter-num" data-target="<%: totalHotels %>" data-suffix="+">0</span></h3>
                <p>Partner Hotels &amp; Resorts</p>
            </div>
            <div class="stat-item">
                <i class="fa-solid fa-ticket"></i>
                <h3><span class="counter-num" data-target="<%: totalBookingsDisplay %>" data-suffix="+">0</span></h3>
                <p>Happy Travelers Booked</p>
            </div>
            <div class="stat-item">
                <i class="fa-solid fa-star"></i>
                <h3><span class="counter-num" data-target="<%: avgRatingStr %>" data-decimals="1" data-suffix="/5">0</span></h3>
                <p>Average Guest Rating</p>
            </div>
        </div>
    </section>

    <!-- Dynamic Upcoming Events & Festivals -->
    <asp:Panel ID="pnlEvents" runat="server" style="padding: 36px 0 60px;">
        <div class="section-header reveal">
            <span class="section-tag"><i class="fa-solid fa-calendar-star"></i> Seasonal Highlights</span>
            <h2 class="section-title">Upcoming Travel Events &amp; Retreats</h2>
            <p class="section-desc">Join curated festivals, adventure camps, and seasonal departures happening soon.</p>
        </div>

        <div class="events-grid">
            <asp:Repeater ID="rptEvents" runat="server">
                <ItemTemplate>
                    <div class="event-card reveal">
                        <div class="event-img-wrap">
                            <img src='<%# DbHelper.ResolveImageUrl(Eval("img")) %>' alt='<%# DbHelper.SafeAttr(Eval("en")) %>' onerror="this.src='https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=800&q=80';" />
                            <span class="event-date-pill"><i class="fa-regular fa-calendar"></i> <%# DbHelper.SafeHtml(Eval("event_date")) %></span>
                        </div>
                        <div class="event-body">
                            <span class="tour-location-city"><i class="fa-solid fa-location-dot"></i> <%# DbHelper.SafeHtml(Eval("location")) %></span>
                            <h3><%# DbHelper.SafeHtml(Eval("en")) %></h3>
                            <p><%# DbHelper.SafeHtml(Eval("ed")) %></p>
                            <div style="display:flex; justify-content:space-between; align-items:center; padding-top:12px; border-top:1px solid #f1f5f9;">
                                <span style="font-size:18px; font-weight:800; color:var(--primary-dark);"><%# DbHelper.FormatCurrency(Eval("price")) %></span>
                                <a href='PR Contact.aspx?topic=<%# Server.UrlEncode(Eval("en").ToString()) %>' class="btn-book-now">Join Event <i class="fa-solid fa-arrow-right"></i></a>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </asp:Panel>

    <!-- Dynamic Gallery Preview Strip -->
    <section style="background:#ffffff; padding: 60px 0; border-top:1px solid var(--border); border-bottom:1px solid var(--border);">
        <div class="section-header reveal">
            <span class="section-tag"><i class="fa-solid fa-camera-retro"></i> Wanderlust Moments</span>
            <h2 class="section-title">From Our Travelers' Lens</h2>
            <p class="section-desc">Snapshots from breathtaking valleys, sunlit islands, and joyous group departures.</p>
        </div>
        <div class="gallery-grid" style="margin-bottom:26px;">
            <asp:Repeater ID="rptHomeGallery" runat="server">
                <ItemTemplate>
                    <a href="PR Galary.aspx" class="gallery-card reveal" style="text-decoration:none;">
                        <div class="gallery-card-img" style="height:210px;">
                            <img src='<%# DbHelper.ResolveImageUrl(Eval("img")) %>' alt='<%# DbHelper.SafeAttr(Eval("gn")) %>' onerror="this.src='https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80';" />
                            <span class="gallery-cat-badge"><%# DbHelper.SafeHtml(Eval("category")) %></span>
                            <div class="gallery-zoom-overlay"><i class="fa-solid fa-expand"></i></div>
                        </div>
                        <div class="gallery-info" style="padding:12px 14px;">
                            <h4><%# DbHelper.SafeHtml(Eval("gn")) %></h4>
                        </div>
                    </a>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        <div style="text-align:center;">
            <a href="PR Galary.aspx" class="btn-outline-sm" style="padding:11px 24px; font-size:14px;">
                <i class="fa-solid fa-images"></i> Open Full Gallery &rarr;
            </a>
        </div>
    </section>

    <!-- Dynamic Customer Reviews -->
    <section style="padding: 64px 0 36px;">
        <div class="section-header reveal">
            <span class="section-tag"><i class="fa-solid fa-comments"></i> Traveler Stories</span>
            <h2 class="section-title">What Our Guests Say About Us</h2>
            <p class="section-desc">Real stories, authentic ratings, and unforgettable travel experiences shared by our guests.</p>
        </div>

        <div class="testimonials-grid">
            <asp:Repeater ID="rptTestimonials" runat="server">
                <ItemTemplate>
                    <div class="testimonial-card reveal">
                        <div class="stars-row"><%# DbHelper.RenderStarsHtml(Eval("rating")) %></div>
                        <p class="testimonial-quote">"<%# DbHelper.SafeHtml(Eval("Suggestion")) %>"</p>
                        <div class="testimonial-author">
                            <div class="author-avatar"><%# DbHelper.SafeFirstChar(Eval("name"), "V") %></div>
                            <div class="author-info">
                                <h4><%# DbHelper.SafeHtml(string.IsNullOrEmpty(Eval("name").ToString()) ? "Verified Traveler" : Eval("name")) %></h4>
                                <span>Verified Guest &bull; Satisfied: <%# DbHelper.SafeHtml(Eval("stastify")) %></span>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <div style="text-align: center; margin-top: 32px;">
            <a href="feedback.aspx" style="color: var(--primary); font-weight: 700; text-decoration: none; font-size: 15px;">
                <i class="fa-solid fa-pen-to-square"></i> Share Your Own Experience &rarr;
            </a>
        </div>
    </section>

    <!-- Dynamic Promotional CTA -->
    <section class="cta-banner">
        <div class="cta-box reveal">
            <div class="cta-text">
                <h2><%: CtaTitle %></h2>
                <p><%: CtaSubtitle %></p>
            </div>
            <div style="display:flex; gap:12px; flex-wrap:wrap;">
                <a href="PR Contact.aspx" class="btn-primary-hero" style="background: var(--accent); color: var(--dark); font-weight: 800;">
                    <i class="fa-solid fa-paper-plane"></i> <%: CtaButtonText %>
                </a>
                <a href="TrackBooking.aspx" class="btn-secondary-hero">
                    <i class="fa-solid fa-route"></i> Track Booking
                </a>
            </div>
        </div>
    </section>

    <script type="text/javascript">
        function filterHomeTours(btn, cat) {
            var tabs = document.querySelectorAll("#homeCatTabs .cat-tab");
            for (var i = 0; i < tabs.length; i++) tabs[i].classList.remove("active");
            btn.classList.add("active");

            var cards = document.querySelectorAll("#homePackagesGrid .tour-card");
            for (var j = 0; j < cards.length; j++) {
                var cardCat = cards[j].getAttribute("data-category") || "";
                if (cat === "all" || cardCat.toLowerCase() === cat.toLowerCase()) {
                    cards[j].style.display = "flex";
                } else {
                    cards[j].style.display = "none";
                }
            }
        }
    </script>
</asp:Content>
