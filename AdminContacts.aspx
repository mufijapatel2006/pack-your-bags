<%@ Page Title="Customer Inquiries - Pack your Bags Admin" Language="C#" MasterPageFile="~/AdminMaster.master" AutoEventWireup="true" CodeFile="AdminContacts.aspx.cs" Inherits="AdminContacts" %>

<asp:Content ID="Content1" ContentPlaceHolderID="cphPageTitle" Runat="Server">
    Customer Inquiries &amp; Messages
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:Label ID="lblMsg" runat="server" Visible="false" />

    <!-- Search Toolbar -->
    <div class="admin-panel" style="margin-bottom: 24px;">
        <div class="admin-panel-body" style="padding: 18px 24px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 14px;">
            <div style="display: flex; gap: 12px; align-items: center;">
                <asp:TextBox ID="txtSearch" runat="server" placeholder="Search by name, email, destination..." CssClass="admin-input" style="width: 280px;" />
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="admin-btn-primary" OnClick="btnSearch_Click" />
                <asp:LinkButton ID="btnReset" runat="server" Text="Reset" CssClass="btn-action btn-action-view" OnClick="btnReset_Click" />
            </div>

            <div style="font-size: 13.5px; color: var(--admin-text-muted); font-weight: 600;">
                <asp:Literal ID="litCount" runat="server">Total: 0</asp:Literal>
            </div>
        </div>
    </div>

    <!-- Inquiries Table Panel -->
    <div class="admin-panel">
        <div class="admin-panel-header">
            <div class="admin-panel-title">
                <i class="fa fa-envelope-open-text"></i>
                <h3>Inquiry Submissions</h3>
            </div>
        </div>

        <div class="admin-panel-body" style="padding: 0;">
            <div class="admin-table-wrap">
                <asp:GridView ID="gvContacts" runat="server" AutoGenerateColumns="False" CssClass="admin-table" GridLines="None" EmptyDataText="No customer inquiries found." OnRowCommand="gvContacts_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="id" HeaderText="ID" ItemStyle-Width="50px" />

                        <asp:TemplateField HeaderText="Customer Name">
                            <ItemTemplate>
                                <b><%# Eval("fn") %> <%# Eval("ln") %></b>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Contact Info">
                            <ItemTemplate>
                                <span style="font-size: 13px;"><i class="fa fa-phone"></i> <%# Eval("phone") %></span><br/>
                                <span style="font-size: 12px; color: #64748b;"><i class="fa fa-envelope"></i> <%# Eval("email") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="cont" HeaderText="Interested Destination" />

                        <asp:TemplateField HeaderText="Inquiry Message">
                            <ItemTemplate>
                                <p style="font-size: 13px; color: var(--admin-text-main); line-height: 1.5;"><%# Eval("sub") %></p>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Received Date">
                            <ItemTemplate>
                                <span style="font-size: 12.5px; color: #64748b;">
                                    <%# Eval("created_date") != DBNull.Value ? Convert.ToDateTime(Eval("created_date")).ToString("dd MMM yyyy") : "N/A" %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Action" ItemStyle-Width="100px">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteInquiry" CommandArgument='<%# Eval("id") %>' CssClass="btn-action btn-action-delete" OnClientClick="return confirm('Delete this customer inquiry?');">
                                    <i class="fa fa-trash"></i> Delete
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</asp:Content>
