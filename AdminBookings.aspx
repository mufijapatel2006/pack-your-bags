<%@ Page Title="Customer Bookings - Pack your Bags Admin" Language="C#" MasterPageFile="~/AdminMaster.master" AutoEventWireup="true" CodeFile="AdminBookings.aspx.cs" Inherits="AdminBookings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="cphPageTitle" Runat="Server">
    Customer Booking Management
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .invoice-modal {
            display: none; position: fixed; z-index: 9999; inset: 0;
            background: rgba(15, 23, 42, 0.72); align-items: center; justify-content: center; padding: 20px;
        }
        .invoice-card {
            background: #fff; width: 100%; max-width: 760px; border-radius: var(--admin-radius);
            box-shadow: var(--admin-shadow-lg); padding: 34px; max-height: 90vh; overflow-y: auto;
        }
        .invoice-header { display: flex; justify-content: space-between; align-items: center; border-bottom: 2px solid var(--admin-border); padding-bottom: 16px; margin-bottom: 20px; }
        .invoice-table { width: 100%; border-collapse: collapse; margin: 16px 0; }
        .invoice-table th, .invoice-table td { padding: 10px 14px; border: 1px solid var(--admin-border); font-size: 13.5px; }
        .invoice-table th { background: #f8fafc; font-weight: 700; }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:Label ID="lblMsg" runat="server" Visible="false" />

    <div class="admin-panel" style="margin-bottom: 22px;">
        <div class="admin-panel-body" style="padding: 16px 22px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 12px;">
            <div style="display: flex; gap: 10px; align-items: center; flex-wrap: wrap;">
                <asp:TextBox ID="txtSearch" runat="server" placeholder="Search name, phone, tour..." CssClass="admin-input" style="width: 240px;" />
                <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="admin-select" style="width: 160px;">
                    <asp:ListItem Value="" Text="All Statuses" />
                    <asp:ListItem Value="Confirmed" Text="Confirmed" />
                    <asp:ListItem Value="Pending" Text="Pending" />
                    <asp:ListItem Value="Completed" Text="Completed" />
                    <asp:ListItem Value="Cancelled" Text="Cancelled" />
                </asp:DropDownList>
                <asp:Button ID="btnFilter" runat="server" Text="Filter" CssClass="admin-btn-primary" OnClick="btnFilter_Click" />
                <asp:LinkButton ID="btnReset" runat="server" Text="Reset" CssClass="btn-action btn-action-view" OnClick="btnReset_Click" />
            </div>

            <div style="display:flex; gap:10px; align-items:center;">
                <span style="font-size: 13px; color: var(--admin-text-muted); font-weight: 600;"><asp:Literal ID="litCount" runat="server">Total: 0</asp:Literal></span>
                <asp:LinkButton ID="btnExportCsv" runat="server" CssClass="btn-action btn-action-export" style="padding:8px 14px;" OnClick="btnExportCsv_Click">
                    <i class="fa-solid fa-file-csv"></i> Export CSV
                </asp:LinkButton>
            </div>
        </div>
    </div>

    <div class="admin-panel">
        <div class="admin-panel-header">
            <div class="admin-panel-title"><i class="fa-solid fa-ticket"></i><h3>All Customer Bookings</h3></div>
        </div>
        <div class="admin-panel-body" style="padding: 0;">
            <div class="admin-table-wrap">
                <asp:GridView ID="gvBookings" runat="server" AutoGenerateColumns="False" CssClass="admin-table" GridLines="None" EmptyDataText="No bookings match the search criteria." OnRowCommand="gvBookings_RowCommand">
                    <Columns>
                        <asp:TemplateField HeaderText="Ref">
                            <ItemTemplate><b>#BK-<%# Eval("id") %></b></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Customer">
                            <ItemTemplate>
                                <b><%# DbHelper.SafeHtml(Eval("name")) %></b><br/>
                                <span style="font-size:12px; color:#64748b;"><%# DbHelper.SafeHtml(Eval("cont")) %></span><br/>
                                <span style="font-size:11.5px; color:#94a3b8;"><%# DbHelper.SafeHtml(Eval("email")) %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Tour &amp; Route">
                            <ItemTemplate>
                                <b style="color:var(--admin-primary);"><%# DbHelper.SafeHtml(Eval("tour")) %></b><br/>
                                <span style="font-size:12px; color:#64748b;"><%# DbHelper.SafeHtml(Eval("living")) %> &rarr; <%# DbHelper.SafeHtml(Eval("going")) %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Travelers">
                            <ItemTemplate>
                                <b><%# Eval("member") %></b> <span style="font-size:12px; color:#64748b;">(A:<%# Eval("adult") %> C:<%# Eval("child") %>)</span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Fare &amp; Promo">
                            <ItemTemplate>
                                <b><%# DbHelper.FormatCurrency(Eval("total_cost")) %></b>
                                <%# Eval("coupon_code") != DBNull.Value && !string.IsNullOrEmpty(Eval("coupon_code").ToString()) ? "<br/><span style='font-size:11px; color:#0d9488; font-weight:700;'>Code: " + DbHelper.SafeHtml(Eval("coupon_code")) + "</span>" : "" %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='badge-status <%# DbHelper.StatusBadgeClass(Eval("status")) %>'><%# DbHelper.SafeHtml(Eval("status")) %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Manage">
                            <ItemTemplate>
                                <div class="btn-action-group">
                                    <asp:LinkButton ID="btnInvoice" runat="server" CommandName="ViewInvoice" CommandArgument='<%# Eval("id") %>' CssClass="btn-action btn-action-view" CausesValidation="false" title="Voucher"><i class="fa-solid fa-print"></i></asp:LinkButton>
                                    <asp:LinkButton ID="btnConfirm" runat="server" CommandName="SetStatus" CommandArgument='<%# Eval("id") + "|Confirmed" %>' CssClass="btn-action btn-action-edit" CausesValidation="false" title="Confirm"><i class="fa-solid fa-check"></i></asp:LinkButton>
                                    <asp:LinkButton ID="btnComplete" runat="server" CommandName="SetStatus" CommandArgument='<%# Eval("id") + "|Completed" %>' CssClass="btn-action btn-action-export" CausesValidation="false" title="Complete"><i class="fa-solid fa-flag-checkered"></i></asp:LinkButton>
                                    <asp:LinkButton ID="btnCancel" runat="server" CommandName="SetStatus" CommandArgument='<%# Eval("id") + "|Cancelled" %>' CssClass="btn-action btn-action-delete" CausesValidation="false" title="Cancel"><i class="fa-solid fa-xmark"></i></asp:LinkButton>
                                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteBooking" CommandArgument='<%# Eval("id") %>' CssClass="btn-action btn-action-delete" CausesValidation="false" title="Delete" OnClientClick="return confirm('Permanently delete this booking?');"><i class="fa-solid fa-trash"></i></asp:LinkButton>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <asp:Panel ID="pnlInvoiceModal" runat="server" Visible="false" CssClass="invoice-modal" style="display:flex;">
        <div class="invoice-card">
            <div class="invoice-header">
                <div>
                    <h2 style="font-size:21px;"><i class="fa-solid fa-plane-departure" style="color:var(--admin-primary);"></i> Pack your Bags Voucher</h2>
                    <p style="font-size:13px; color:#64748b;">Ref: <b><asp:Literal ID="litModalRef" runat="server" /></b></p>
                </div>
                <div style="text-align:right;">
                    <span class="badge-status badge-confirmed"><asp:Literal ID="litModalStatus" runat="server" /></span>
                    <div style="font-size:22px; font-weight:800; color:var(--admin-primary); margin-top:4px;"><asp:Literal ID="litModalTotal" runat="server" /></div>
                </div>
            </div>
            <table class="invoice-table">
                <tr><th>Passenger</th><td><b><asp:Literal ID="litModalName" runat="server" /></b></td><th>Govt ID</th><td><asp:Literal ID="litModalAadhar" runat="server" /></td></tr>
                <tr><th>Phone</th><td><asp:Literal ID="litModalPhone" runat="server" /></td><th>Email</th><td><asp:Literal ID="litModalEmail" runat="server" /></td></tr>
                <tr><th>Address</th><td colspan="3"><asp:Literal ID="litModalAddress" runat="server" /></td></tr>
                <tr><th>Tour</th><td><b><asp:Literal ID="litModalTour" runat="server" /></b></td><th>Duration</th><td><asp:Literal ID="litModalDuration" runat="server" /></td></tr>
                <tr><th>Route</th><td><asp:Literal ID="litModalLiving" runat="server" /> &rarr; <asp:Literal ID="litModalGoing" runat="server" /></td><th>Payment Mode</th><td><asp:Literal ID="litModalPay" runat="server" /></td></tr>
                <tr><th>Travelers</th><td><asp:Literal ID="litModalMembers" runat="server" /></td><th>Promo Applied</th><td><asp:Literal ID="litModalCoupon" runat="server" /></td></tr>
            </table>
            <div style="display:flex; justify-content:flex-end; gap:10px; margin-top:20px;">
                <button type="button" onclick="window.print()" class="admin-btn-primary"><i class="fa-solid fa-print"></i> Print Voucher</button>
                <asp:Button ID="btnCloseModal" runat="server" Text="Close" CssClass="btn-action btn-action-view" OnClick="btnCloseModal_Click" />
            </div>
        </div>
    </asp:Panel>
</asp:Content>
