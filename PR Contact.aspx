<%@ Page Title="Contact Us - Pack your Bags" Language="C#" MasterPageFile="~/MasterPage3.master" AutoEventWireup="true" CodeFile="PR Contact.aspx.cs" Inherits="PR_Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .faq-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 18px; }
        .faq-box {
            background: #ffffff; border-radius: var(--radius-md);
            padding: 22px 24px; border: 1px solid var(--border);
            box-shadow: var(--shadow-sm); cursor: pointer; transition: var(--transition);
        }
        .faq-box:hover { border-color: #93c5fd; box-shadow: var(--shadow-md); }
        .faq-box h4 {
            font-size: 15.5px; font-weight: 700; color: var(--primary-dark);
            display: flex; align-items: center; justify-content: space-between; gap: 10px;
        }
        .faq-answer { font-size: 14px; color: var(--text-soft); line-height: 1.65; margin-top: 10px; }
        @media (max-width: 820px) { .faq-grid { grid-template-columns: 1fr; } }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="page-banner">
        <h1>Contact Our Travel Experts</h1>
        <p>Have questions about a holiday package, custom itinerary, event, or group booking? We are here to help.</p>
        <div class="breadcrumbs">
            <a href="PR HomePage.aspx">Home</a> &bull; <span>Contact Us</span>
        </div>
    </div>

    <div class="contact-container">
        <div class="contact-info-panel">
            <div class="contact-info-card">
                <div class="contact-icon"><i class="fa-solid fa-location-dot"></i></div>
                <div>
                    <h4 style="font-size: 16px; font-weight: 800; color: var(--dark); margin-bottom: 4px;">Headquarters</h4>
                    <p style="font-size: 14px; color: #64748b;"><%: Address %></p>
                </div>
            </div>

            <div class="contact-info-card">
                <div class="contact-icon"><i class="fa-solid fa-phone-volume"></i></div>
                <div>
                    <h4 style="font-size: 16px; font-weight: 800; color: var(--dark); margin-bottom: 4px;">Helpline &amp; WhatsApp</h4>
                    <p style="font-size: 14px; color: #64748b;"><%: Phone1 %><br /><%: Phone2 %></p>
                </div>
            </div>

            <div class="contact-info-card">
                <div class="contact-icon"><i class="fa-solid fa-envelope-open-text"></i></div>
                <div>
                    <h4 style="font-size: 16px; font-weight: 800; color: var(--dark); margin-bottom: 4px;">Email Support</h4>
                    <p style="font-size: 14px; color: #64748b;"><%: Email1 %><br /><%: Email2 %></p>
                </div>
            </div>

            <div class="contact-info-card">
                <div class="contact-icon"><i class="fa-solid fa-clock"></i></div>
                <div>
                    <h4 style="font-size: 16px; font-weight: 800; color: var(--dark); margin-bottom: 4px;">Operational Hours</h4>
                    <p style="font-size: 14px; color: #64748b;"><%: WorkingHours %><br />Emergency Concierge: 24/7</p>
                </div>
            </div>
        </div>

        <div class="contact-form-card">
            <h3 style="font-size: 24px; font-weight: 800; color: var(--dark); margin-bottom: 6px;">Send Us An Inquiry</h3>
            <p style="font-size: 14px; color: #64748b; margin-bottom: 24px;">Our destination specialists typically respond within 2 business hours.</p>

            <asp:Label ID="lblMsg" runat="server" Visible="false" />

            <div class="form-grid-2">
                <div class="form-group">
                    <label>First Name <span class="required">*</span></label>
                    <asp:TextBox ID="TextBox1" runat="server" placeholder="Enter first name" CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="rfv1" runat="server" ControlToValidate="TextBox1" ErrorMessage="First name is required" ForeColor="#ef4444" Display="Dynamic" Font-Size="12px" />
                </div>

                <div class="form-group">
                    <label>Last Name <span class="required">*</span></label>
                    <asp:TextBox ID="TextBox2" runat="server" placeholder="Enter last name" CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="rfv2" runat="server" ControlToValidate="TextBox2" ErrorMessage="Last name is required" ForeColor="#ef4444" Display="Dynamic" Font-Size="12px" />
                </div>
            </div>

            <div class="form-grid-2">
                <div class="form-group">
                    <label>Phone Number <span class="required">*</span></label>
                    <asp:TextBox ID="TextBox3" runat="server" placeholder="Enter phone number" CssClass="form-control" TextMode="Phone" />
                    <asp:RequiredFieldValidator ID="rfv3" runat="server" ControlToValidate="TextBox3" ErrorMessage="Phone number is required" ForeColor="#ef4444" Display="Dynamic" Font-Size="12px" />
                </div>

                <div class="form-group">
                    <label>Email Address <span class="required">*</span></label>
                    <asp:TextBox ID="TextBox4" runat="server" placeholder="Enter email address" CssClass="form-control" TextMode="Email" />
                    <asp:RequiredFieldValidator ID="rfv4" runat="server" ControlToValidate="TextBox4" ErrorMessage="Email is required" ForeColor="#ef4444" Display="Dynamic" Font-Size="12px" />
                </div>
            </div>

            <div class="form-group">
                <label>Interested Destination / Event</label>
                <asp:TextBox ID="TextBox5" runat="server" placeholder="e.g. Manali, Shimla, Andaman, Custom Group Tour" CssClass="form-control" />
            </div>

            <div class="form-group">
                <label>Message / Tour Requirements <span class="required">*</span></label>
                <asp:TextBox ID="TextBox6" runat="server" TextMode="MultiLine" Rows="4" placeholder="Tell us about your planned travel dates, traveler count, and special requests..." CssClass="form-control" />
                <asp:RequiredFieldValidator ID="rfv6" runat="server" ControlToValidate="TextBox6" ErrorMessage="Please write your inquiry message" ForeColor="#ef4444" Display="Dynamic" Font-Size="12px" />
            </div>

            <asp:Button ID="Button1" runat="server" Text="Send Inquiry Now" CssClass="btn-primary-hero" style="width: 100%; justify-content: center; margin-top: 8px;" OnClick="Button1_Click" />
        </div>
    </div>

    <!-- Dynamic FAQs from Database -->
    <div style="max-width: 1240px; margin: 0 auto 72px; padding: 0 20px;">
        <div class="section-header reveal">
            <span class="section-tag"><i class="fa-solid fa-circle-question"></i> Help &amp; Advice</span>
            <h2 class="section-title">Frequently Asked Questions</h2>
        </div>

        <div class="faq-grid">
            <asp:Repeater ID="rptFaqs" runat="server">
                <ItemTemplate>
                    <div class="faq-box reveal visible" onclick="toggleFaq(this)">
                        <h4>
                            <span><i class="fa-solid fa-circle-question" style="color:var(--accent); margin-right:6px;"></i> <%# DbHelper.SafeHtml(Eval("question")) %></span>
                            <i class="fa-solid fa-chevron-down" style="font-size:13px; color:#94a3b8;"></i>
                        </h4>
                        <div class="faq-answer"><%# DbHelper.SafeHtml(Eval("answer")) %></div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>

    <script type="text/javascript">
        function toggleFaq(box) {
            var ans = box.querySelector(".faq-answer");
            if (!ans) return;
            ans.style.display = (ans.style.display === "none") ? "block" : "none";
        }
    </script>
</asp:Content>
