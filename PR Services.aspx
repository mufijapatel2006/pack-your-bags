<%@ Page Title="Tour Packages & Destinations - Pack your Bags" Language="C#" MasterPageFile="~/MasterPage3.master" AutoEventWireup="true" CodeFile="PR Services.aspx.cs" Inherits="PR_Services" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .filter-toolbar {
            background: #ffffff;
            border-radius: var(--radius-lg);
            padding: 20px 24px;
            box-shadow: var(--shadow-lg);
            margin: -72px auto 38px;
            max-width: 1240px;
            position: relative;
            z-index: 15;
            border: 1px solid var(--border);
        }
        .filter-grid {
            display: grid;
            grid-template-columns: 1.5fr 1fr 1fr 1fr 1fr auto;
            gap: 12px;
            align-items: center;
        }
        .filter-input {
            width: 100%;
            border: 1.5px solid var(--border);
            padding: 10px 13px;
            border-radius: var(--radius-sm);
            font-size: 13.5px;
            outline: none;
            background: #f8fafc;
            height: 42px;
        }
        .filter-input:focus { border-color: var(--primary); background: #fff; }
        .filter-btn {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
            color: #ffffff;
            border: none;
            padding: 0 20px;
            height: 42px;
            border-radius: var(--radius-sm);
            font-weight: 700;
            font-size: 13.5px;
            cursor: pointer;
        }
        .filter-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 12px;
            padding-top: 12px;
            border-top: 1px solid #f1f5f9;
            font-size: 13px;
            color: var(--text-soft);
            flex-wrap: wrap;
            gap: 10px;
        }
        @media (max-width: 1024px) {
            .filter-grid { grid-template-columns: 1fr 1fr; }
        }
        @media (max-width: 640px) {
            .filter-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="page-banner">
        <h1>Handcrafted Tour Packages</h1>
        <p>Explore our complete catalog of curated holidays across mountains, beaches, heritage cities, and thrilling retreats.</p>
        <div class="breadcrumbs">
            <a href="PR HomePage.aspx">Home</a> &bull; <span>Tour Packages</span>
        </div>
    </div>

    <div style="padding: 0 20px;">
        <div class="filter-toolbar">
            <div class="filter-grid">
                <asp:TextBox ID="txtSearch" runat="server" placeholder="Search destination, keyword..." CssClass="filter-input" />
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="filter-input" />
                <asp:DropDownList ID="ddlFilterDept" runat="server" CssClass="filter-input" />
                <asp:DropDownList ID="ddlSeason" runat="server" CssClass="filter-input">
                    <asp:ListItem Value="" Text="All Seasons" />
                    <asp:ListItem Value="Summer" Text="Summer" />
                    <asp:ListItem Value="Winter" Text="Winter" />
                    <asp:ListItem Value="Monsoon" Text="Monsoon" />
                </asp:DropDownList>
                <asp:DropDownList ID="ddlSort" runat="server" CssClass="filter-input">
                    <asp:ListItem Value="newest" Text="Sort: Latest" />
                    <asp:ListItem Value="price_asc" Text="Price: Low to High" />
                    <asp:ListItem Value="price_desc" Text="Price: High to Low" />
                    <asp:ListItem Value="rating_desc" Text="Top Rated" />
                </asp:DropDownList>
                <asp:Button ID="btnFilter" runat="server" Text="Apply" CssClass="filter-btn" OnClick="btnFilter_Click" />
            </div>
            <div class="filter-meta">
                <div><i class="fa-solid fa-layer-group" style="color:var(--primary);"></i> <asp:Label ID="lblPackageCount" runat="server" Text="Showing all packages"></asp:Label></div>
                <asp:LinkButton ID="btnReset" runat="server" OnClick="btnReset_Click" style="color:var(--primary); font-weight:700; text-decoration:none;">
                    <i class="fa-solid fa-rotate-left"></i> Reset All Filters
                </asp:LinkButton>
            </div>
        </div>
    </div>

    <div style="margin-bottom: 72px;">
        <div class="packages-grid">
            <asp:Repeater ID="rptPackages" runat="server">
                <ItemTemplate>
                    <div class="tour-card reveal visible">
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
                                <div class="tour-meta-item"><i class="fa-regular fa-calendar"></i> <%# DbHelper.SafeHtml(Eval("fdate")) %> - <%# DbHelper.SafeHtml(Eval("tdate")) %></div>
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
                                        Book <i class="fa-solid fa-ticket"></i>
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <asp:Panel ID="pnlNoData" runat="server" Visible="false" style="text-align: center; padding: 70px 20px;">
            <div style="font-size: 54px; color: #cbd5e1; margin-bottom: 16px;"><i class="fa-solid fa-compass"></i></div>
            <h3 style="font-size: 24px; color: var(--dark); margin-bottom: 8px;">No Tour Packages Matched</h3>
            <p style="color: #64748b; margin-bottom: 22px;">Try clearing your search or switching category filters to see all available destinations.</p>
            <asp:LinkButton ID="btnReset2" runat="server" CssClass="btn-book-now" style="padding:12px 26px;" OnClick="btnReset_Click">View All Packages</asp:LinkButton>
        </asp:Panel>
    </div>
</asp:Content>
