<%@ Page Title="Dashboard - Pack your Bags Admin" Language="C#" MasterPageFile="~/AdminMaster.master" AutoEventWireup="true" CodeFile="AdminDashboard.aspx.cs" Inherits="AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="cphPageTitle" Runat="Server">
    Dashboard &amp; Live Analytics
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" Runat="Server">
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js"></script>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <!-- 6 Dynamic KPI Cards -->
    <div class="admin-stats-grid">
        <a href="AdminBookings.aspx" class="admin-stat-card">
            <div class="stat-card-info">
                <h3><%: TotalRevenueStr %></h3>
                <p>Confirmed Booking Value</p>
            </div>
            <div class="stat-card-icon stat-icon-teal"><i class="fa-solid fa-indian-rupee-sign"></i></div>
        </a>

        <a href="AdminTours.aspx" class="admin-stat-card">
            <div class="stat-card-info">
                <h3><%: TotalTours %></h3>
                <p>Active Tour Packages</p>
            </div>
            <div class="stat-card-icon stat-icon-blue"><i class="fa-solid fa-suitcase-rolling"></i></div>
        </a>

        <a href="AdminBookings.aspx" class="admin-stat-card">
            <div class="stat-card-info">
                <h3><%: TotalBookings %></h3>
                <p>Customer Bookings</p>
            </div>
            <div class="stat-card-icon stat-icon-green"><i class="fa-solid fa-ticket"></i></div>
        </a>

        <a href="AdminHotels.aspx" class="admin-stat-card">
            <div class="stat-card-info">
                <h3><%: TotalHotels %></h3>
                <p>Partner Hotels &amp; Stays</p>
            </div>
            <div class="stat-card-icon stat-icon-amber"><i class="fa-solid fa-hotel"></i></div>
        </a>

        <a href="AdminContacts.aspx" class="admin-stat-card">
            <div class="stat-card-info">
                <h3><%: TotalInquiries %></h3>
                <p>Customer Inquiries</p>
            </div>
            <div class="stat-card-icon stat-icon-rose"><i class="fa-solid fa-envelope-open-text"></i></div>
        </a>

        <a href="AdminSettings.aspx" class="admin-stat-card">
            <div class="stat-card-info">
                <h3><%: TotalSubscribers %></h3>
                <p>Newsletter Subscribers</p>
            </div>
            <div class="stat-card-icon stat-icon-purple"><i class="fa-solid fa-users"></i></div>
        </a>
    </div>

    <!-- Real SQL-Driven Interactive Charts -->
    <div class="charts-grid">
        <div class="admin-panel" style="margin-bottom:0;">
            <div class="admin-panel-header">
                <div class="admin-panel-title">
                    <i class="fa-solid fa-chart-column"></i>
                    <h3>Bookings by Destination</h3>
                </div>
                <span style="font-size:12px; color:#64748b;">Live SQL Aggregation</span>
            </div>
            <div class="admin-panel-body" style="height:280px;">
                <canvas id="destChart"></canvas>
            </div>
        </div>

        <div class="admin-panel" style="margin-bottom:0;">
            <div class="admin-panel-header">
                <div class="admin-panel-title">
                    <i class="fa-solid fa-chart-pie"></i>
                    <h3>Booking Status Breakdown</h3>
                </div>
            </div>
            <div class="admin-panel-body" style="height:280px; display:flex; align-items:center; justify-content:center;">
                <canvas id="statusChart"></canvas>
            </div>
        </div>
    </div>

    <!-- Quick Shortcuts Bar -->
    <div class="admin-panel" style="margin:24px 0;">
        <div class="admin-panel-body" style="padding: 16px 22px; display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 12px;">
            <div style="font-weight: 800; color: var(--admin-text-main); display: flex; align-items: center; gap: 8px;">
                <i class="fa-solid fa-bolt" style="color: var(--admin-accent);"></i> Quick Actions:
            </div>
            <div style="display: flex; gap: 8px; flex-wrap: wrap;">
                <a href="AdminTours.aspx" class="admin-btn-primary" style="padding:8px 14px; font-size:12.5px;"><i class="fa-solid fa-plus"></i> Add Tour</a>
                <a href="AdminHotels.aspx" class="btn-action btn-action-edit" style="padding:8px 14px;"><i class="fa-solid fa-hotel"></i> Manage Hotels</a>
                <a href="AdminCoupons.aspx" class="btn-action btn-action-export" style="padding:8px 14px;"><i class="fa-solid fa-tags"></i> Promo Coupons</a>
                <a href="AdminEvents.aspx" class="btn-action btn-action-view" style="padding:8px 14px;"><i class="fa-solid fa-calendar-plus"></i> Add Event</a>
                <a href="AdminSettings.aspx" class="btn-action btn-action-view" style="padding:8px 14px;"><i class="fa-solid fa-sliders"></i> Edit Site CMS</a>
            </div>
        </div>
    </div>

    <!-- Recent Bookings -->
    <div class="admin-panel">
        <div class="admin-panel-header">
            <div class="admin-panel-title">
                <i class="fa-solid fa-calendar-check"></i>
                <h3>Recent Customer Bookings</h3>
            </div>
            <a href="AdminBookings.aspx" class="btn-action btn-action-view">View All &rarr;</a>
        </div>
        <div class="admin-panel-body" style="padding:0;">
            <div class="admin-table-wrap">
                <asp:GridView ID="gvRecentBookings" runat="server" AutoGenerateColumns="False" CssClass="admin-table" GridLines="None" EmptyDataText="No bookings registered yet.">
                    <Columns>
                        <asp:TemplateField HeaderText="Ref">
                            <ItemTemplate><b>#BK-<%# Eval("id") %></b></ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="name" HeaderText="Passenger" />
                        <asp:BoundField DataField="cont" HeaderText="Contact" />
                        <asp:BoundField DataField="tour" HeaderText="Destination" />
                        <asp:TemplateField HeaderText="Amount">
                            <ItemTemplate><b><%# DbHelper.FormatCurrency(Eval("total_cost")) %></b></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='badge-status <%# DbHelper.StatusBadgeClass(Eval("status")) %>'><%# DbHelper.SafeHtml(Eval("status")) %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <div class="admin-form-grid-2" style="gap:22px;">
        <div class="admin-panel" style="margin:0;">
            <div class="admin-panel-header">
                <div class="admin-panel-title"><i class="fa-solid fa-envelope"></i><h3>Latest Inquiries</h3></div>
                <a href="AdminContacts.aspx" class="btn-action btn-action-view">All &rarr;</a>
            </div>
            <div class="admin-panel-body" style="padding:0;">
                <asp:GridView ID="gvRecentInquiries" runat="server" AutoGenerateColumns="False" CssClass="admin-table" GridLines="None" EmptyDataText="No inquiries yet.">
                    <Columns>
                        <asp:TemplateField HeaderText="Customer">
                            <ItemTemplate><b><%# DbHelper.SafeHtml(Eval("fn")) %> <%# DbHelper.SafeHtml(Eval("ln")) %></b><br/><span style="font-size:11.5px; color:#64748b;"><%# DbHelper.SafeHtml(Eval("email")) %></span></ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="cont" HeaderText="Topic" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>

        <div class="admin-panel" style="margin:0;">
            <div class="admin-panel-header">
                <div class="admin-panel-title"><i class="fa-solid fa-star"></i><h3>Latest Guest Reviews</h3></div>
                <a href="AdminFeedback.aspx" class="btn-action btn-action-view">All &rarr;</a>
            </div>
            <div class="admin-panel-body" style="padding:0;">
                <asp:GridView ID="gvRecentFeedback" runat="server" AutoGenerateColumns="False" CssClass="admin-table" GridLines="None" EmptyDataText="No reviews yet.">
                    <Columns>
                        <asp:TemplateField HeaderText="Reviewer">
                            <ItemTemplate><b><%# DbHelper.SafeHtml(Eval("name")) %></b></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Rating">
                            <ItemTemplate><span style="color:#f59e0b;"><%# DbHelper.RenderStars(Eval("rating")) %></span></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Review">
                            <ItemTemplate><span style="font-size:12.5px;"><%# DbHelper.SafeHtml(Eval("Suggestion")) %></span></ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        (function () {
            var destLabels = <%= DestLabelsJson %>;
            var destData = <%= DestCountsJson %>;
            var statusLabels = <%= StatusLabelsJson %>;
            var statusData = <%= StatusCountsJson %>;

            if (typeof Chart !== "undefined") {
                var dCtx = document.getElementById("destChart");
                if (dCtx) {
                    new Chart(dCtx, {
                        type: "bar",
                        data: {
                            labels: destLabels,
                            datasets: [{
                                label: "Bookings",
                                data: destData,
                                backgroundColor: "rgba(37, 99, 235, 0.85)",
                                borderRadius: 8
                            }]
                        },
                        options: {
                            responsive: true,
                            maintainAspectRatio: false,
                            plugins: { legend: { display: false } },
                            scales: { y: { beginAtZero: true, ticks: { stepSize: 1 } } }
                        }
                    });
                }

                var sCtx = document.getElementById("statusChart");
                if (sCtx) {
                    new Chart(sCtx, {
                        type: "doughnut",
                        data: {
                            labels: statusLabels,
                            datasets: [{
                                data: statusData,
                                backgroundColor: ["#10b981", "#f59e0b", "#6366f1", "#ef4444"]
                            }]
                        },
                        options: {
                            responsive: true,
                            maintainAspectRatio: false,
                            plugins: { legend: { position: "bottom" } }
                        }
                    });
                }
            }
        })();
    </script>
</asp:Content>
