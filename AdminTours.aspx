<%@ Page Title="Manage Tour Packages - Pack your Bags Admin" Language="C#" MasterPageFile="~/AdminMaster.master" AutoEventWireup="true" CodeFile="AdminTours.aspx.cs" Inherits="AdminTours" %>

<asp:Content ID="Content1" ContentPlaceHolderID="cphPageTitle" Runat="Server">
    Manage Tour Packages
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .img-preview-box { display: flex; align-items: center; gap: 14px; margin-top: 8px; }
        .img-preview-thumb { width: 92px; height: 64px; border-radius: 8px; object-fit: cover; border: 1px solid var(--admin-border); }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:Label ID="lblMsg" runat="server" Visible="false" />

    <asp:Panel ID="pnlForm" runat="server" CssClass="form-drawer">
        <asp:HiddenField ID="hfServiceId" runat="server" Value="0" />
        <asp:HiddenField ID="hfExistingImg" runat="server" Value="" />

        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; border-bottom: 1px solid var(--admin-border); padding-bottom: 14px;">
            <div class="admin-panel-title">
                <i class="fa-solid fa-suitcase-rolling"></i>
                <h3><asp:Literal ID="litFormTitle" runat="server">Add New Tour Package</asp:Literal></h3>
            </div>
            <asp:Button ID="btnCancelForm" runat="server" Text="Close Form" CssClass="btn-action btn-action-view" OnClick="btnCancelForm_Click" CausesValidation="false" />
        </div>

        <div class="admin-form-grid-3">
            <div class="admin-form-group">
                <label>Destination / Tour Name *</label>
                <asp:TextBox ID="txtSn" runat="server" placeholder="e.g. Goa, Kashmir, Manali" CssClass="admin-input" />
                <asp:RequiredFieldValidator ID="rfv1" runat="server" ControlToValidate="txtSn" ErrorMessage="Required" ForeColor="#ef4444" Display="Dynamic" Font-Size="11.5px" ValidationGroup="vgTour" />
            </div>
            <div class="admin-form-group">
                <label>Category *</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="admin-select">
                    <asp:ListItem Value="Hill Station" Text="Hill Station" />
                    <asp:ListItem Value="Beach" Text="Beach" />
                    <asp:ListItem Value="Adventure" Text="Adventure" />
                    <asp:ListItem Value="Heritage" Text="Heritage" />
                    <asp:ListItem Value="Nature" Text="Nature" />
                    <asp:ListItem Value="Honeymoon" Text="Honeymoon" />
                    <asp:ListItem Value="Family" Text="Family" />
                    <asp:ListItem Value="International" Text="International" />
                </asp:DropDownList>
            </div>
            <div class="admin-form-group">
                <label>Departure City *</label>
                <asp:TextBox ID="txtDept" runat="server" placeholder="e.g. Mumbai, Pune, Delhi" CssClass="admin-input" />
                <asp:RequiredFieldValidator ID="rfv2" runat="server" ControlToValidate="txtDept" ErrorMessage="Required" ForeColor="#ef4444" Display="Dynamic" Font-Size="11.5px" ValidationGroup="vgTour" />
            </div>
        </div>

        <div class="admin-form-grid-3">
            <div class="admin-form-group">
                <label>Base Cost (₹ per adult) *</label>
                <asp:TextBox ID="txtCost" runat="server" placeholder="e.g. 25000" CssClass="admin-input" />
                <asp:RequiredFieldValidator ID="rfv3" runat="server" ControlToValidate="txtCost" ErrorMessage="Required" ForeColor="#ef4444" Display="Dynamic" Font-Size="11.5px" ValidationGroup="vgTour" />
            </div>
            <div class="admin-form-group">
                <label>Package Discount (%)</label>
                <asp:TextBox ID="txtDiscount" runat="server" TextMode="Number" Text="0" CssClass="admin-input" />
            </div>
            <div class="admin-form-group">
                <label>Duration Text</label>
                <asp:TextBox ID="txtDuration" runat="server" placeholder="e.g. 5 Days / 4 Nights" CssClass="admin-input" />
            </div>
        </div>

        <div class="admin-form-grid-3">
            <div class="admin-form-group">
                <label>Start Date *</label>
                <asp:TextBox ID="txtFdate" runat="server" placeholder="e.g. 15/05/2027" CssClass="admin-input" />
                <asp:RequiredFieldValidator ID="rfv4" runat="server" ControlToValidate="txtFdate" ErrorMessage="Required" ForeColor="#ef4444" Display="Dynamic" Font-Size="11.5px" ValidationGroup="vgTour" />
            </div>
            <div class="admin-form-group">
                <label>End Date *</label>
                <asp:TextBox ID="txtTdate" runat="server" placeholder="e.g. 21/05/2027" CssClass="admin-input" />
                <asp:RequiredFieldValidator ID="rfv5" runat="server" ControlToValidate="txtTdate" ErrorMessage="Required" ForeColor="#ef4444" Display="Dynamic" Font-Size="11.5px" ValidationGroup="vgTour" />
            </div>
            <div class="admin-form-group">
                <label>Best Season</label>
                <asp:DropDownList ID="ddlSeason" runat="server" CssClass="admin-select">
                    <asp:ListItem Value="Summer" Text="Summer" />
                    <asp:ListItem Value="Winter" Text="Winter" />
                    <asp:ListItem Value="Monsoon" Text="Monsoon" />
                    <asp:ListItem Value="All Year" Text="All Year" />
                </asp:DropDownList>
            </div>
        </div>

        <div class="admin-form-grid-3">
            <div class="admin-form-group">
                <label>Rating (1.0 - 5.0)</label>
                <asp:TextBox ID="txtRating" runat="server" Text="4.8" CssClass="admin-input" />
            </div>
            <div class="admin-form-group">
                <label>Max Group Seats</label>
                <asp:TextBox ID="txtSeats" runat="server" TextMode="Number" Text="30" CssClass="admin-input" />
            </div>
            <div class="admin-form-group" style="justify-content:center; padding-top:18px;">
                <label style="display:flex; align-items:center; gap:8px; cursor:pointer;">
                    <asp:CheckBox ID="chkFeatured" runat="server" Checked="true" /> Show on Homepage Featured Section
                </label>
            </div>
        </div>

        <div class="admin-form-grid-2">
            <div class="admin-form-group">
                <label>Upload Tour Photo</label>
                <asp:FileUpload ID="fuImage" runat="server" CssClass="admin-input" />
                <div class="img-preview-box" id="pnlPreview" runat="server" visible="false">
                    <img id="imgCurrent" runat="server" class="img-preview-thumb" alt="Current image" />
                    <span style="font-size: 12px; color: #64748b;">Current photo</span>
                </div>
            </div>
            <div class="admin-form-group">
                <label>OR Paste Direct Image URL</label>
                <asp:TextBox ID="txtImageUrl" runat="server" placeholder="https://images.unsplash.com/..." CssClass="admin-input" />
            </div>
        </div>

        <div class="admin-form-group">
            <label>Inclusions (comma-separated)</label>
            <asp:TextBox ID="txtInclusions" runat="server" placeholder="Hotel Stay,Daily Breakfast,Sightseeing Cab,Airport Pickup,Tour Guide" CssClass="admin-input" />
        </div>

        <div class="admin-form-group">
            <label>Overview &amp; Highlights (Description) *</label>
            <asp:TextBox ID="txtSd" runat="server" TextMode="MultiLine" Rows="3" placeholder="Detailed overview of this destination..." CssClass="admin-textarea" />
            <asp:RequiredFieldValidator ID="rfv6" runat="server" ControlToValidate="txtSd" ErrorMessage="Required" ForeColor="#ef4444" Display="Dynamic" Font-Size="11.5px" ValidationGroup="vgTour" />
        </div>

        <div class="admin-form-group">
            <label>Day-by-Day Itinerary (separate days with | or new line, e.g. "Day 1: Arrival &amp; Check-in | Day 2: Sightseeing")</label>
            <asp:TextBox ID="txtItinerary" runat="server" TextMode="MultiLine" Rows="4" placeholder="Day 1: Arrival & check-in&#10;Day 2: Local sightseeing..." CssClass="admin-textarea" />
        </div>

        <div style="display: flex; gap: 12px; margin-top: 18px;">
            <asp:Button ID="btnSave" runat="server" Text="Save Tour Package" CssClass="admin-btn-primary" OnClick="btnSave_Click" ValidationGroup="vgTour" />
            <asp:Button ID="btnReset" runat="server" Text="Clear Form" CssClass="btn-action btn-action-view" OnClick="btnReset_Click" CausesValidation="false" />
        </div>
    </asp:Panel>

    <div class="admin-panel">
        <div class="admin-panel-header">
            <div class="admin-panel-title">
                <i class="fa-solid fa-map-location-dot"></i>
                <h3>All Tour Packages</h3>
            </div>
            <div style="display: flex; gap: 10px; align-items: center; flex-wrap:wrap;">
                <asp:TextBox ID="txtSearch" runat="server" placeholder="Search destination..." CssClass="admin-input" style="width: 220px; padding: 8px 12px;" />
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="admin-btn-primary" style="padding: 8px 14px;" OnClick="btnSearch_Click" CausesValidation="false" />
                <asp:Button ID="btnShowAdd" runat="server" Text="+ Add New Tour" CssClass="admin-btn-primary" style="background: linear-gradient(135deg, #059669 0%, #10b981 100%); padding: 8px 16px;" OnClick="btnShowAdd_Click" CausesValidation="false" />
            </div>
        </div>

        <div class="admin-panel-body" style="padding: 0;">
            <div class="admin-table-wrap">
                <asp:GridView ID="gvPackages" runat="server" AutoGenerateColumns="False" CssClass="admin-table" GridLines="None" EmptyDataText="No tour packages found." OnRowCommand="gvPackages_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="si" HeaderText="ID" ItemStyle-Width="50px" />
                        <asp:TemplateField HeaderText="Photo">
                            <ItemTemplate>
                                <img src='<%# DbHelper.ResolveImageUrl(Eval("img")) %>' alt='<%# DbHelper.SafeAttr(Eval("sn")) %>' class="table-thumb" />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Destination">
                            <ItemTemplate>
                                <b><%# DbHelper.SafeHtml(Eval("sn")) %></b><br/>
                                <span style="font-size:11.5px; color:#64748b;"><%# DbHelper.SafeHtml(Eval("category")) %> &bull; <%# DbHelper.SafeHtml(Eval("duration_text")) %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="dept" HeaderText="Departure" />
                        <asp:TemplateField HeaderText="Price / Discount">
                            <ItemTemplate>
                                <b style="color: var(--admin-primary);"><%# DbHelper.GetDiscountedPrice(Eval("cost"), Eval("discount_percent")) %></b>
                                <%# DbHelper.HasDiscount(Eval("discount_percent")) ? "<br/><span class='badge-status badge-pending'>" + Eval("discount_percent") + "% OFF</span>" : "" %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Featured">
                            <ItemTemplate>
                                <span class='badge-status <%# Eval("is_featured") != DBNull.Value && Convert.ToBoolean(Eval("is_featured")) ? "badge-confirmed" : "badge-completed" %>'>
                                    <%# Eval("is_featured") != DBNull.Value && Convert.ToBoolean(Eval("is_featured")) ? "Yes" : "No" %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <div class="btn-action-group">
                                    <a href='TourDetails.aspx?id=<%# Eval("si") %>' target="_blank" class="btn-action btn-action-view" title="Preview"><i class="fa-solid fa-eye"></i></a>
                                    <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditTour" CommandArgument='<%# Eval("si") %>' CssClass="btn-action btn-action-edit" CausesValidation="false"><i class="fa-solid fa-pen"></i> Edit</asp:LinkButton>
                                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteTour" CommandArgument='<%# Eval("si") %>' CssClass="btn-action btn-action-delete" OnClientClick="return confirm('Delete this tour package permanently?');" CausesValidation="false"><i class="fa-solid fa-trash"></i></asp:LinkButton>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</asp:Content>
