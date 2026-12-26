<%@ Page Title="Manage Reviews & Feedback - Pack your Bags Admin" Language="C#" MasterPageFile="~/AdminMaster.master" AutoEventWireup="true" CodeFile="AdminFeedback.aspx.cs" Inherits="AdminFeedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="cphPageTitle" Runat="Server">
    Guest Reviews &amp; Feedback
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:Label ID="lblMsg" runat="server" Visible="false" />

    <!-- Search Toolbar -->
    <div class="admin-panel" style="margin-bottom: 24px;">
        <div class="admin-panel-body" style="padding: 18px 24px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 14px;">
            <div style="display: flex; gap: 12px; align-items: center;">
                <asp:TextBox ID="txtSearch" runat="server" placeholder="Search by name, email, keyword..." CssClass="admin-input" style="width: 280px;" />
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="admin-btn-primary" OnClick="btnSearch_Click" />
                <asp:LinkButton ID="btnReset" runat="server" Text="Reset" CssClass="btn-action btn-action-view" OnClick="btnReset_Click" />
            </div>

            <div style="font-size: 13.5px; color: var(--admin-text-muted); font-weight: 600;">
                <asp:Literal ID="litCount" runat="server">Total: 0</asp:Literal>
            </div>
        </div>
    </div>

    <!-- Feedback Table Panel -->
    <div class="admin-panel">
        <div class="admin-panel-header">
            <div class="admin-panel-title">
                <i class="fa fa-star"></i>
                <h3>Traveler Reviews Library</h3>
            </div>
        </div>

        <div class="admin-panel-body" style="padding: 0;">
            <div class="admin-table-wrap">
                <asp:GridView ID="gvFeedback" runat="server" AutoGenerateColumns="False" CssClass="admin-table" GridLines="None" EmptyDataText="No customer reviews found." OnRowCommand="gvFeedback_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="id" HeaderText="ID" ItemStyle-Width="50px" />

                        <asp:TemplateField HeaderText="Reviewer">
                            <ItemTemplate>
                                <b><%# Eval("name") %></b><br/>
                                <span style="font-size: 12px; color: #64748b;"><i class="fa fa-envelope"></i> <%# Eval("email") %></span><br/>
                                <span style="font-size: 12px; color: #64748b;"><i class="fa fa-phone"></i> <%# Eval("phone") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Rating &amp; Satisfaction">
                            <ItemTemplate>
                                <span style="color: #f59e0b; font-size: 15px;">
                                    <%# DbHelper.RenderStars(Eval("rating")) %>
                                </span><br/>
                                <span class='badge-status <%# Eval("stastify").ToString().ToLower() == "yes" ? "badge-confirmed" : "badge-cancelled" %>'>
                                    Satisfied: <%# Eval("stastify") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Review Comments / Suggestions">
                            <ItemTemplate>
                                <p style="font-size: 13.5px; color: var(--admin-text-main); line-height: 1.6;"><%# Eval("Suggestion") %></p>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Date">
                            <ItemTemplate>
                                <span style="font-size: 12.5px; color: #64748b;">
                                    <%# Eval("created_date") != DBNull.Value ? Convert.ToDateTime(Eval("created_date")).ToString("dd MMM yyyy") : "N/A" %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Action" ItemStyle-Width="100px">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteFeedback" CommandArgument='<%# Eval("id") %>' CssClass="btn-action btn-action-delete" OnClientClick="return confirm('Delete this feedback review?');">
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
