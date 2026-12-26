<%@ Page Title="Manage Hotels & Stays - Pack your Bags Admin" Language="C#" MasterPageFile="~/AdminMaster.master" AutoEventWireup="true" CodeFile="AdminHotels.aspx.cs" Inherits="AdminHotels" %>

<asp:Content ID="Content1" ContentPlaceHolderID="cphPageTitle" Runat="Server">
    Manage Partner Hotels &amp; Stays
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:Label ID="lblMsg" runat="server" Visible="false" />

    <asp:Panel ID="pnlForm" runat="server" CssClass="form-drawer" Visible="false">
        <asp:HiddenField ID="hfHotelId" runat="server" Value="0" />
        <asp:HiddenField ID="hfExistingImg" runat="server" Value="" />

        <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:18px; border-bottom:1px solid var(--admin-border); padding-bottom:12px;">
            <div class="admin-panel-title"><i class="fa-solid fa-hotel"></i><h3><asp:Literal ID="litFormTitle" runat="server">Add New Hotel</asp:Literal></h3></div>
            <asp:Button ID="btnCancel" runat="server" Text="Close" CssClass="btn-action btn-action-view" OnClick="btnCancel_Click" CausesValidation="false" />
        </div>

        <div class="admin-form-grid-3">
            <div class="admin-form-group">
                <label>Hotel / Resort Name *</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="admin-input" placeholder="e.g. Grand Himalayan Resort" />
                <asp:RequiredFieldValidator ID="rfv1" runat="server" ControlToValidate="txtName" ErrorMessage="Required" ForeColor="#ef4444" Display="Dynamic" Font-Size="11.5px" ValidationGroup="vgHotel" />
            </div>
            <div class="admin-form-group">
                <label>Location *</label>
                <asp:TextBox ID="txtLocation" runat="server" CssClass="admin-input" placeholder="e.g. Manali, Himachal Pradesh" />
                <asp:RequiredFieldValidator ID="rfv2" runat="server" ControlToValidate="txtLocation" ErrorMessage="Required" ForeColor="#ef4444" Display="Dynamic" Font-Size="11.5px" ValidationGroup="vgHotel" />
            </div>
            <div class="admin-form-group">
                <label>Category</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="admin-select">
                    <asp:ListItem Value="5-Star Luxury Resort" Text="5-Star Luxury Resort" />
                    <asp:ListItem Value="Beachfront Villa" Text="Beachfront Villa" />
                    <asp:ListItem Value="Heritage Boutique" Text="Heritage Boutique" />
                    <asp:ListItem Value="Hillside Resort" Text="Hillside Resort" />
                    <asp:ListItem Value="Luxury Glamping" Text="Luxury Glamping" />
                    <asp:ListItem Value="Boutique Villa" Text="Boutique Villa" />
                </asp:DropDownList>
            </div>
        </div>

        <div class="admin-form-grid-3">
            <div class="admin-form-group">
                <label>Price Per Night (₹) *</label>
                <asp:TextBox ID="txtPrice" runat="server" CssClass="admin-input" placeholder="e.g. 6500" />
            </div>
            <div class="admin-form-group">
                <label>Star Rating (1-5)</label>
                <asp:DropDownList ID="ddlStars" runat="server" CssClass="admin-select">
                    <asp:ListItem Value="5" Text="5 Stars" />
                    <asp:ListItem Value="4" Text="4 Stars" />
                    <asp:ListItem Value="3" Text="3 Stars" />
                </asp:DropDownList>
            </div>
            <div class="admin-form-group">
                <label>Linked Tour Destination</label>
                <asp:TextBox ID="txtLinkedTour" runat="server" CssClass="admin-input" placeholder="e.g. manali, Shimla, Ooty" />
            </div>
        </div>

        <div class="admin-form-grid-2">
            <div class="admin-form-group">
                <label>Upload Hotel Photo</label>
                <asp:FileUpload ID="fuImage" runat="server" CssClass="admin-input" />
            </div>
            <div class="admin-form-group">
                <label>OR Paste Direct Image URL</label>
                <asp:TextBox ID="txtImageUrl" runat="server" CssClass="admin-input" placeholder="https://images.unsplash.com/..." />
            </div>
        </div>

        <div class="admin-form-group">
            <label>Amenities (comma-separated)</label>
            <asp:TextBox ID="txtAmenities" runat="server" CssClass="admin-input" placeholder="Free WiFi,Pool,Spa,Breakfast Included,Bonfire" />
        </div>

        <div class="admin-form-group">
            <label>Description</label>
            <asp:TextBox ID="txtDesc" runat="server" TextMode="MultiLine" Rows="3" CssClass="admin-textarea" />
        </div>

        <asp:Button ID="btnSave" runat="server" Text="Save Hotel" CssClass="admin-btn-primary" OnClick="btnSave_Click" ValidationGroup="vgHotel" />
    </asp:Panel>

    <div class="admin-panel">
        <div class="admin-panel-header">
            <div class="admin-panel-title"><i class="fa-solid fa-hotel"></i><h3>Partner Hotels Directory</h3></div>
            <asp:Button ID="btnShowAdd" runat="server" Text="+ Add New Hotel" CssClass="admin-btn-primary" style="background:linear-gradient(135deg,#059669,#10b981);" OnClick="btnShowAdd_Click" CausesValidation="false" />
        </div>
        <div class="admin-panel-body" style="padding:0;">
            <div class="admin-table-wrap">
                <asp:GridView ID="gvHotels" runat="server" AutoGenerateColumns="False" CssClass="admin-table" GridLines="None" EmptyDataText="No hotels added yet." OnRowCommand="gvHotels_RowCommand">
                    <Columns>
                        <asp:TemplateField HeaderText="Photo">
                            <ItemTemplate><img src='<%# DbHelper.ResolveImageUrl(Eval("image_url")) %>' class="table-thumb" alt="" /></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Hotel / Resort">
                            <ItemTemplate><b><%# DbHelper.SafeHtml(Eval("name")) %></b><br/><span style="font-size:12px; color:#64748b;"><%# DbHelper.SafeHtml(Eval("category")) %></span></ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="location" HeaderText="Location" />
                        <asp:TemplateField HeaderText="Rating">
                            <ItemTemplate><span style="color:#f59e0b;"><%# DbHelper.RenderStars(Eval("star_rating")) %></span></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Rate/Night">
                            <ItemTemplate><b><%# DbHelper.FormatCurrency(Eval("price_per_night")) %></b></ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="linked_tour" HeaderText="Linked Tour" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <div class="btn-action-group">
                                    <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditHotel" CommandArgument='<%# Eval("id") %>' CssClass="btn-action btn-action-edit" CausesValidation="false"><i class="fa-solid fa-pen"></i> Edit</asp:LinkButton>
                                    <asp:LinkButton ID="btnDel" runat="server" CommandName="DeleteHotel" CommandArgument='<%# Eval("id") %>' CssClass="btn-action btn-action-delete" CausesValidation="false" OnClientClick="return confirm('Delete this hotel?');"><i class="fa-solid fa-trash"></i></asp:LinkButton>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</asp:Content>
