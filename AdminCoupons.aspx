<%@ Page Title="Promo Coupons - Pack your Bags Admin" Language="C#" MasterPageFile="~/AdminMaster.master" AutoEventWireup="true" CodeFile="AdminCoupons.aspx.cs" Inherits="AdminCoupons" %>

<asp:Content ID="Content1" ContentPlaceHolderID="cphPageTitle" Runat="Server">
    Promo Codes &amp; Coupons
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" Runat="Server"></asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:Label ID="lblMsg" runat="server" Visible="false" />

    <div class="admin-panel">
        <div class="admin-panel-header">
            <div class="admin-panel-title"><i class="fa-solid fa-plus-circle"></i><h3>Create New Promo Code</h3></div>
        </div>
        <div class="admin-panel-body">
            <div class="admin-form-grid-3">
                <div class="admin-form-group">
                    <label>Coupon Code *</label>
                    <asp:TextBox ID="txtCode" runat="server" CssClass="admin-input" placeholder="e.g. WINTER25" style="text-transform:uppercase;" />
                    <asp:RequiredFieldValidator ID="rfv1" runat="server" ControlToValidate="txtCode" ErrorMessage="Required" ForeColor="#ef4444" Display="Dynamic" Font-Size="11.5px" ValidationGroup="vgCpn" />
                </div>
                <div class="admin-form-group">
                    <label>Discount Percent (%) *</label>
                    <asp:TextBox ID="txtPct" runat="server" TextMode="Number" Text="10" CssClass="admin-input" />
                </div>
                <div class="admin-form-group">
                    <label>Max Discount Cap (₹)</label>
                    <asp:TextBox ID="txtMax" runat="server" TextMode="Number" Text="5000" CssClass="admin-input" />
                </div>
            </div>
            <div class="admin-form-grid-2">
                <div class="admin-form-group">
                    <label>Description</label>
                    <asp:TextBox ID="txtDesc" runat="server" CssClass="admin-input" placeholder="e.g. 25% off up to Rs. 5,000 on winter trips" />
                </div>
                <div class="admin-form-group">
                    <label>Expiry Date Label</label>
                    <asp:TextBox ID="txtExpiry" runat="server" CssClass="admin-input" placeholder="e.g. 31 Dec 2027" />
                </div>
            </div>
            <asp:Button ID="btnAdd" runat="server" Text="Create Promo Code" CssClass="admin-btn-primary" OnClick="btnAdd_Click" ValidationGroup="vgCpn" />
        </div>
    </div>

    <div class="admin-panel">
        <div class="admin-panel-header">
            <div class="admin-panel-title"><i class="fa-solid fa-tags"></i><h3>All Promo Coupons</h3></div>
        </div>
        <div class="admin-panel-body" style="padding:0;">
            <div class="admin-table-wrap">
                <asp:GridView ID="gvCoupons" runat="server" AutoGenerateColumns="False" CssClass="admin-table" GridLines="None" EmptyDataText="No promo coupons found." OnRowCommand="gvCoupons_RowCommand">
                    <Columns>
                        <asp:TemplateField HeaderText="Code">
                            <ItemTemplate><b style="background:#fffbeb; color:#b45309; padding:4px 10px; border-radius:6px; border:1px dashed #f59e0b;"><%# DbHelper.SafeHtml(Eval("code")) %></b></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Discount">
                            <ItemTemplate><b><%# Eval("discount_percent") %>% OFF</b> (max <%# DbHelper.FormatCurrency(Eval("max_discount")) %>)</ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="description" HeaderText="Description" />
                        <asp:BoundField DataField="expiry_date" HeaderText="Expiry" />
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='badge-status <%# Convert.ToBoolean(Eval("is_active")) ? "badge-confirmed" : "badge-cancelled" %>'>
                                    <%# Convert.ToBoolean(Eval("is_active")) ? "Active" : "Paused" %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <div class="btn-action-group">
                                    <asp:LinkButton ID="btnToggle" runat="server" CommandName="Toggle" CommandArgument='<%# Eval("id") %>' CssClass="btn-action btn-action-edit" CausesValidation="false">
                                        <%# Convert.ToBoolean(Eval("is_active")) ? "Pause" : "Activate" %>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnDel" runat="server" CommandName="DeleteCpn" CommandArgument='<%# Eval("id") %>' CssClass="btn-action btn-action-delete" CausesValidation="false" OnClientClick="return confirm('Delete this promo code?');"><i class="fa-solid fa-trash"></i></asp:LinkButton>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</asp:Content>
