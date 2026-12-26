<%@ Page Title="Traveler Reviews & Feedback - Pack your Bags" Language="C#" MasterPageFile="~/MasterPage3.master" AutoEventWireup="true" CodeFile="feedback.aspx.cs" Inherits="feedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .feedback-wrapper {
            max-width: 1200px; margin: 0 auto 70px; padding: 0 20px;
            display: grid; grid-template-columns: 1fr 1fr; gap: 36px; align-items: start;
        }
        .feedback-form-card {
            background: #ffffff; border-radius: var(--radius-lg);
            padding: 36px; box-shadow: var(--shadow-md); border: 1px solid var(--border);
        }
        .rating-summary-bar {
            background: linear-gradient(135deg, #072d52 0%, #0b4f8c 100%);
            color: #fff; border-radius: var(--radius-md); padding: 20px 24px;
            display: flex; align-items: center; justify-content: space-between; margin-bottom: 20px;
        }
        @media (max-width: 900px) { .feedback-wrapper { grid-template-columns: 1fr; } }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="page-banner">
        <h1>Traveler Reviews &amp; Feedback</h1>
        <p>Your honest experience helps us elevate our tour quality and guide future explorers.</p>
        <div class="breadcrumbs">
            <a href="PR HomePage.aspx">Home</a> &bull; <span>Reviews</span>
        </div>
    </div>

    <div class="feedback-wrapper">
        <div class="feedback-form-card">
            <h3 style="font-size: 22px; font-weight: 800; color: var(--dark); margin-bottom: 6px;">Share Your Experience</h3>
            <p style="font-size: 14px; color: #64748b; margin-bottom: 24px;">Tell us about your recent vacation, tour guides, and hotel stay.</p>

            <asp:Label ID="lblMsg" runat="server" Visible="false" />

            <div class="form-group">
                <label>Your Name <span class="required">*</span></label>
                <asp:TextBox ID="txtName" runat="server" placeholder="Enter your full name" CssClass="form-control" />
                <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="Name is required" ForeColor="#ef4444" Display="Dynamic" Font-Size="12px" />
            </div>

            <div class="form-grid-2">
                <div class="form-group">
                    <label>Email Address <span class="required">*</span></label>
                    <asp:TextBox ID="txtEmail" runat="server" placeholder="name@example.com" CssClass="form-control" TextMode="Email" />
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" ForeColor="#ef4444" Display="Dynamic" Font-Size="12px" />
                </div>
                <div class="form-group">
                    <label>Phone Number <span class="required">*</span></label>
                    <asp:TextBox ID="txtPhone" runat="server" placeholder="Mobile number" CssClass="form-control" TextMode="Phone" />
                    <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone is required" ForeColor="#ef4444" Display="Dynamic" Font-Size="12px" />
                </div>
            </div>

            <div class="form-grid-2">
                <div class="form-group">
                    <label>Overall Experience Rating</label>
                    <asp:DropDownList ID="ddlRating" runat="server" CssClass="form-control">
                        <asp:ListItem Value="5" Text="5 Stars - Exceptional" Selected="True" />
                        <asp:ListItem Value="4" Text="4 Stars - Very Good" />
                        <asp:ListItem Value="3" Text="3 Stars - Good" />
                        <asp:ListItem Value="2" Text="2 Stars - Fair" />
                        <asp:ListItem Value="1" Text="1 Star - Needs Improvement" />
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label>Satisfied with Services?</label>
                    <asp:DropDownList ID="ddlSatisfy" runat="server" CssClass="form-control">
                        <asp:ListItem Value="Yes" Text="Yes, Completely Satisfied" Selected="True" />
                        <asp:ListItem Value="No" Text="No, Had Concerns" />
                    </asp:DropDownList>
                </div>
            </div>

            <div class="form-group">
                <label>Your Review &amp; Suggestions <span class="required">*</span></label>
                <asp:TextBox ID="txtSuggestion" runat="server" TextMode="MultiLine" Rows="4" placeholder="How was your holiday? What did you love most?" CssClass="form-control" />
                <asp:RequiredFieldValidator ID="rfvSugg" runat="server" ControlToValidate="txtSuggestion" ErrorMessage="Please provide your feedback" ForeColor="#ef4444" Display="Dynamic" Font-Size="12px" />
            </div>

            <asp:Button ID="btnSubmitFeedback" runat="server" Text="Submit Traveler Review" CssClass="btn-submit-booking" OnClick="btnSubmitFeedback_Click" />
        </div>

        <div>
            <div class="rating-summary-bar">
                <div>
                    <div style="font-size: 36px; font-weight: 800; line-height: 1;"><%: AvgRating %> <span style="font-size:16px; color:#cbd5e1;">/ 5.0</span></div>
                    <div style="color:#fbbf24; font-size:15px; margin-top:4px;"><%: DbHelper.RenderStars(AvgRating) %></div>
                </div>
                <div style="text-align:right;">
                    <div style="font-size: 24px; font-weight: 800;"><%: TotalReviews %></div>
                    <span style="font-size: 12.5px; color: #cbd5e1;">Verified Guest Reviews</span>
                </div>
            </div>

            <div style="display: flex; flex-direction: column; gap: 18px;">
                <asp:Repeater ID="rptReviews" runat="server">
                    <ItemTemplate>
                        <div class="testimonial-card reveal visible">
                            <div class="stars-row"><%# DbHelper.RenderStarsHtml(Eval("rating")) %></div>
                            <p class="testimonial-quote">"<%# DbHelper.SafeHtml(Eval("Suggestion")) %>"</p>
                            <div class="testimonial-author">
                                <div class="author-avatar"><%# DbHelper.SafeFirstChar(Eval("name"), "T") %></div>
                                <div class="author-info">
                                    <h4><%# DbHelper.SafeHtml(Eval("name")) %></h4>
                                    <span>Verified Traveler &bull; Satisfied: <%# DbHelper.SafeHtml(Eval("stastify")) %></span>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </div>
</asp:Content>
