<%@ Page Title="Manage Events - Pack your Bags Admin" Language="C#" MasterPageFile="~/AdminMaster.master" AutoEventWireup="true" CodeFile="AdminEvents.aspx.cs" Inherits="AdminEvents" %>

<asp:Content ID="Content1" ContentPlaceHolderID="cphPageTitle" Runat="Server">
    Manage Events &amp; Seasonal Retreats
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" Runat="Server"></asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:Label ID="lblMsg" runat="server" Visible="false" />

    <div class="admin-panel">
        <div class="admin-panel-header">
            <div class="admin-panel-title"><i class="fa-solid fa-calendar-plus"></i><h3>Add New Travel Event / Retreat</h3></div>
        </div>
        <div class="admin-panel-body">
            <div class="admin-form-grid-3">
                <div class="admin-form-group">
                    <label>Event Title *</label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="admin-input" placeholder="e.g. Himalayan Snow Carnival" />
                    <asp:RequiredFieldValidator ID="rfv1" runat="server" ControlToValidate="txtTitle" ErrorMessage="Required" ForeColor="#ef4444" Display="Dynamic" Font-Size="11.5px" ValidationGroup="vgEvt" />
                </div>
                <div class="admin-form-group">
                    <label>Event Dates *</label>
                    <asp:TextBox ID="txtDates" runat="server" CssClass="admin-input" placeholder="e.g. 15 Jan - 22 Jan" />
                </div>
                <div class="admin-form-group">
                    <label>Location *</label>
                    <asp:TextBox ID="txtLocation" runat="server" CssClass="admin-input" placeholder="e.g. Manali, HP" />
                </div>
            </div>
            <div class="admin-form-grid-3">
                <div class="admin-form-group">
                    <label>Category</label>
                    <asp:DropDownList ID="ddlCategory" runat="server" CssClass="admin-select">
                        <asp:ListItem Value="Festival" Text="Festival" />
                        <asp:ListItem Value="Adventure" Text="Adventure" />
                        <asp:ListItem Value="Wellness" Text="Wellness" />
                        <asp:ListItem Value="Cultural" Text="Cultural" />
                    </asp:DropDownList>
                </div>
                <div class="admin-form-group">
                    <label>Entry / Package Price (₹)</label>
                    <asp:TextBox ID="txtPrice" runat="server" CssClass="admin-input" placeholder="e.g. 4999" />
                </div>
                <div class="admin-form-group">
                    <label>Image URL (or upload below)</label>
                    <asp:TextBox ID="txtImageUrl" runat="server" CssClass="admin-input" placeholder="https://images.unsplash.com/..." />
                </div>
            </div>
            <div class="admin-form-grid-2">
                <div class="admin-form-group">
                    <label>Upload Event Banner</label>
                    <asp:FileUpload ID="fuImage" runat="server" CssClass="admin-input" />
                </div>
                <div class="admin-form-group">
                    <label>Description *</label>
                    <asp:TextBox ID="txtDesc" runat="server" TextMode="MultiLine" Rows="2" CssClass="admin-textarea" />
                </div>
            </div>
            <asp:Button ID="btnAdd" runat="server" Text="Publish Event" CssClass="admin-btn-primary" OnClick="btnAdd_Click" ValidationGroup="vgEvt" />
        </div>
    </div>

    <div class="admin-panel">
        <div class="admin-panel-header">
            <div class="admin-panel-title"><i class="fa-solid fa-calendar-star"></i><h3>Published Events</h3></div>
        </div>
        <div class="admin-panel-body" style="padding:0;">
            <div class="admin-table-wrap">
                <asp:GridView ID="gvEvents" runat="server" AutoGenerateColumns="False" CssClass="admin-table" GridLines="None" EmptyDataText="No events published yet." OnRowCommand="gvEvents_RowCommand">
                    <Columns>
                        <asp:TemplateField HeaderText="Photo">
                            <ItemTemplate><img src='<%# DbHelper.ResolveImageUrl(Eval("img")) %>' class="table-thumb" alt="" /></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Event">
                            <ItemTemplate><b><%# DbHelper.SafeHtml(Eval("en")) %></b><br/><span style="font-size:12px; color:#64748b;"><%# DbHelper.SafeHtml(Eval("category")) %></span></ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="event_date" HeaderText="Dates" />
                        <asp:BoundField DataField="location" HeaderText="Location" />
                        <asp:TemplateField HeaderText="Price">
                            <ItemTemplate><b><%# DbHelper.FormatCurrency(Eval("price")) %></b></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnDel" runat="server" CommandName="DeleteEvt" CommandArgument='<%# Eval("ei") %>' CssClass="btn-action btn-action-delete" CausesValidation="false" OnClientClick="return confirm('Delete this event?');"><i class="fa-solid fa-trash"></i> Delete</asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</asp:Content>
