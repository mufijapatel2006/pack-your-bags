<%@ Page Title="Admin Users & Security - Pack your Bags Admin" Language="C#" MasterPageFile="~/AdminMaster.master" AutoEventWireup="true" CodeFile="AdminUsers.aspx.cs" Inherits="AdminUsers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="cphPageTitle" Runat="Server">
    Admin Security &amp; Users
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:Label ID="lblMsg" runat="server" Visible="false" />

    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 32px;">
        <!-- Add / Update Admin Form -->
        <div class="admin-panel">
            <div class="admin-panel-header">
                <div class="admin-panel-title">
                    <i class="fa fa-user-plus"></i>
                    <h3>Create New Admin Account</h3>
                </div>
            </div>

            <div class="admin-panel-body">
                <div class="admin-form-group">
                    <label>Admin Username <span style="color: #ef4444;">*</span></label>
                    <asp:TextBox ID="txtNewUsername" runat="server" placeholder="Enter new username" CssClass="admin-input" />
                    <asp:RequiredFieldValidator ID="rfv1" runat="server" ControlToValidate="txtNewUsername" ErrorMessage="Username is required" ForeColor="#ef4444" Display="Dynamic" font-size="12px" ValidationGroup="vgUser" />
                </div>

                <div class="admin-form-group">
                    <label>Password <span style="color: #ef4444;">*</span></label>
                    <asp:TextBox ID="txtNewPass" runat="server" TextMode="Password" placeholder="Enter secure password" CssClass="admin-input" />
                    <asp:RequiredFieldValidator ID="rfv2" runat="server" ControlToValidate="txtNewPass" ErrorMessage="Password is required" ForeColor="#ef4444" Display="Dynamic" font-size="12px" ValidationGroup="vgUser" />
                </div>

                <div class="admin-form-group">
                    <label>Confirm Password <span style="color: #ef4444;">*</span></label>
                    <asp:TextBox ID="txtConfirmPass" runat="server" TextMode="Password" placeholder="Confirm password" CssClass="admin-input" />
                    <asp:CompareValidator ID="cvPass" runat="server" ControlToValidate="txtConfirmPass" ControlToCompare="txtNewPass" ErrorMessage="Passwords do not match" ForeColor="#ef4444" Display="Dynamic" font-size="12px" ValidationGroup="vgUser" />
                </div>

                <div style="margin-top: 20px;">
                    <asp:Button ID="btnCreateAdmin" runat="server" Text="Create Admin User" CssClass="admin-btn-primary" OnClick="btnCreateAdmin_Click" ValidationGroup="vgUser" />
                </div>
            </div>
        </div>

        <!-- Admin Users List -->
        <div class="admin-panel">
            <div class="admin-panel-header">
                <div class="admin-panel-title">
                    <i class="fa fa-users-cog"></i>
                    <h3>Existing Admin Accounts</h3>
                </div>
            </div>

            <div class="admin-panel-body" style="padding: 0;">
                <div class="admin-table-wrap">
                    <asp:GridView ID="gvAdmins" runat="server" AutoGenerateColumns="False" CssClass="admin-table" GridLines="None" OnRowCommand="gvAdmins_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="id" HeaderText="ID" ItemStyle-Width="50px" />

                            <asp:TemplateField HeaderText="Username">
                                <ItemTemplate>
                                    <b><%# Eval("username") %></b>
                                    <%# Eval("username").ToString().ToLower() == Session["admin"].ToString().ToLower() ? "<span style='font-size: 11px; background: #dcfce7; color: #15803d; padding: 2px 6px; border-radius: 4px; margin-left: 6px;'>Current</span>" : "" %>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Role">
                                <ItemTemplate>
                                    <span style="font-size: 12px; color: #64748b;">Administrator</span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Action" ItemStyle-Width="100px">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnDeleteAdmin" runat="server" CommandName="DeleteAdmin" CommandArgument='<%# Eval("id") %>' CssClass="btn-action btn-action-delete" OnClientClick="return confirm('Delete this admin account?');" Visible='<%# Eval("username").ToString().ToLower() != Session["admin"].ToString().ToLower() %>'>
                                        <i class="fa fa-trash"></i> Delete
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
