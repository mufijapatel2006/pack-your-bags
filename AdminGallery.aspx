<%@ Page Title="Manage Photo Gallery - Pack your Bags Admin" Language="C#" MasterPageFile="~/AdminMaster.master" AutoEventWireup="true" CodeFile="AdminGallery.aspx.cs" Inherits="AdminGallery" %>

<asp:Content ID="Content1" ContentPlaceHolderID="cphPageTitle" Runat="Server">
    Manage Photo Gallery
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .gallery-admin-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(230px, 1fr)); gap: 18px; }
        .gallery-admin-card { background: #fff; border-radius: var(--admin-radius); border: 1px solid var(--admin-border); overflow: hidden; box-shadow: var(--admin-shadow); display: flex; flex-direction: column; }
        .gallery-admin-thumb { width: 100%; height: 155px; object-fit: cover; display: block; }
        .gallery-admin-body { padding: 14px; display: flex; flex-direction: column; flex: 1; }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:Label ID="lblMsg" runat="server" Visible="false" />

    <div class="admin-panel">
        <div class="admin-panel-header">
            <div class="admin-panel-title"><i class="fa-solid fa-cloud-arrow-up"></i><h3>Upload New Destination Photo</h3></div>
        </div>
        <div class="admin-panel-body">
            <div class="admin-form-grid-3">
                <div class="admin-form-group">
                    <label>Title *</label>
                    <asp:TextBox ID="txtTitle" runat="server" placeholder="e.g. Rohtang Pass, Manali" CssClass="admin-input" />
                    <asp:RequiredFieldValidator ID="rfv1" runat="server" ControlToValidate="txtTitle" ErrorMessage="Required" ForeColor="#ef4444" Display="Dynamic" Font-Size="11.5px" ValidationGroup="vgGal" />
                </div>
                <div class="admin-form-group">
                    <label>Category</label>
                    <asp:DropDownList ID="ddlCategory" runat="server" CssClass="admin-select">
                        <asp:ListItem Value="Mountains" Text="Mountains" />
                        <asp:ListItem Value="Beaches" Text="Beaches" />
                        <asp:ListItem Value="Adventure" Text="Adventure" />
                        <asp:ListItem Value="Nature" Text="Nature" />
                        <asp:ListItem Value="Heritage" Text="Heritage" />
                        <asp:ListItem Value="Resorts" Text="Resorts" />
                    </asp:DropDownList>
                </div>
                <div class="admin-form-group">
                    <label>Short Caption</label>
                    <asp:TextBox ID="txtDesc" runat="server" placeholder="Brief description..." CssClass="admin-input" />
                </div>
            </div>
            <div class="admin-form-grid-2">
                <div class="admin-form-group">
                    <label>Upload Image File</label>
                    <asp:FileUpload ID="fuImage" runat="server" CssClass="admin-input" />
                </div>
                <div class="admin-form-group">
                    <label>OR Paste Direct Image URL</label>
                    <asp:TextBox ID="txtImageUrl" runat="server" placeholder="https://images.unsplash.com/..." CssClass="admin-input" />
                </div>
            </div>
            <asp:Button ID="btnUpload" runat="server" Text="Add Photo to Gallery" CssClass="admin-btn-primary" OnClick="btnUpload_Click" ValidationGroup="vgGal" />
        </div>
    </div>

    <div class="admin-panel">
        <div class="admin-panel-header">
            <div class="admin-panel-title"><i class="fa-solid fa-images"></i><h3>Gallery Photos Library</h3></div>
        </div>
        <div class="admin-panel-body">
            <div class="gallery-admin-grid">
                <asp:Repeater ID="rptGallery" runat="server" OnItemCommand="rptGallery_ItemCommand">
                    <ItemTemplate>
                        <div class="gallery-admin-card">
                            <img src='<%# DbHelper.ResolveImageUrl(Eval("img")) %>' alt='<%# DbHelper.SafeAttr(Eval("gn")) %>' class="gallery-admin-thumb" />
                            <div class="gallery-admin-body">
                                <span style="font-size:11px; font-weight:700; color:var(--admin-primary); margin-bottom:4px;"><%# DbHelper.SafeHtml(Eval("category")) %></span>
                                <h4 style="font-size:15px; font-weight:700; margin-bottom:4px;"><%# DbHelper.SafeHtml(Eval("gn")) %></h4>
                                <p style="font-size:12.5px; color:#64748b; margin-bottom:12px; flex:1; display:-webkit-box; -webkit-line-clamp:2; -webkit-box-orient:vertical; overflow:hidden;"><%# DbHelper.SafeHtml(Eval("gd")) %></p>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeletePhoto" CommandArgument='<%# Eval("gi") %>' CssClass="btn-action btn-action-delete" style="width:100%; justify-content:center;" OnClientClick="return confirm('Delete this photo?');" CausesValidation="false">
                                    <i class="fa-solid fa-trash"></i> Delete
                                </asp:LinkButton>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </div>
</asp:Content>
