<%@ Page Title="Website CMS & Settings - Pack your Bags Admin" Language="C#" MasterPageFile="~/AdminMaster.master" AutoEventWireup="true" CodeFile="AdminSettings.aspx.cs" Inherits="AdminSettings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="cphPageTitle" Runat="Server">
    Website CMS, Hero Slides &amp; Content
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" Runat="Server"></asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:Label ID="lblMsg" runat="server" Visible="false" />

    <!-- 1. Brand, Contact & Promo Settings -->
    <div class="admin-panel">
        <div class="admin-panel-header">
            <div class="admin-panel-title"><i class="fa-solid fa-sliders"></i><h3>Global Site Settings (Header, Footer, Promo Bar &amp; About)</h3></div>
        </div>
        <div class="admin-panel-body">
            <div class="admin-form-grid-3">
                <div class="admin-form-group"><label>Brand Name</label><asp:TextBox ID="txtBrandName" runat="server" CssClass="admin-input" /></div>
                <div class="admin-form-group"><label>Brand Accent Word</label><asp:TextBox ID="txtBrandAccent" runat="server" CssClass="admin-input" /></div>
                <div class="admin-form-group"><label>Brand Tagline</label><asp:TextBox ID="txtTagline" runat="server" CssClass="admin-input" /></div>
            </div>
            <div class="admin-form-grid-3">
                <div class="admin-form-group"><label>Primary Phone</label><asp:TextBox ID="txtPhone1" runat="server" CssClass="admin-input" /></div>
                <div class="admin-form-group"><label>WhatsApp Number (digits only)</label><asp:TextBox ID="txtWhatsapp" runat="server" CssClass="admin-input" /></div>
                <div class="admin-form-group"><label>Primary Email</label><asp:TextBox ID="txtEmail1" runat="server" CssClass="admin-input" /></div>
            </div>
            <div class="admin-form-grid-2">
                <div class="admin-form-group"><label>Announcement Bar Text</label><asp:TextBox ID="txtAnnouncement" runat="server" CssClass="admin-input" /></div>
                <div class="admin-form-group"><label>Announcement Coupon Code</label><asp:TextBox ID="txtAnnCode" runat="server" CssClass="admin-input" /></div>
            </div>
            <div class="admin-form-grid-2">
                <div class="admin-form-group"><label>CTA Banner Headline</label><asp:TextBox ID="txtCtaTitle" runat="server" CssClass="admin-input" /></div>
                <div class="admin-form-group"><label>CTA Banner Subtext</label><asp:TextBox ID="txtCtaSub" runat="server" CssClass="admin-input" /></div>
            </div>
            <div class="admin-form-grid-2">
                <div class="admin-form-group"><label>Office Address</label><asp:TextBox ID="txtAddress" runat="server" CssClass="admin-input" /></div>
                <div class="admin-form-group"><label>Working Hours</label><asp:TextBox ID="txtHours" runat="server" CssClass="admin-input" /></div>
            </div>
            <div class="admin-form-group"><label>Footer About Summary</label><asp:TextBox ID="txtFooterAbout" runat="server" TextMode="MultiLine" Rows="2" CssClass="admin-textarea" /></div>
            <div class="admin-form-grid-2">
                <div class="admin-form-group"><label>About Story Headline</label><asp:TextBox ID="txtAboutTitle" runat="server" CssClass="admin-input" /></div>
                <div class="admin-form-group"><label>Years of Excellence Badge</label><asp:TextBox ID="txtAboutYears" runat="server" CssClass="admin-input" /></div>
            </div>
            <div class="admin-form-group"><label>About Story Paragraph 1</label><asp:TextBox ID="txtAboutP1" runat="server" TextMode="MultiLine" Rows="2" CssClass="admin-textarea" /></div>
            <asp:Button ID="btnSaveSettings" runat="server" Text="Save Global Settings Live" CssClass="admin-btn-primary" OnClick="btnSaveSettings_Click" CausesValidation="false" />
        </div>
    </div>

    <!-- 2. Hero Slides Carousel Manager -->
    <div class="admin-panel">
        <div class="admin-panel-header">
            <div class="admin-panel-title"><i class="fa-solid fa-panorama"></i><h3>Homepage Hero Slideshow</h3></div>
        </div>
        <div class="admin-panel-body">
            <div class="admin-form-grid-3">
                <div class="admin-form-group"><label>Badge Tag</label><asp:TextBox ID="txtSlideTag" runat="server" CssClass="admin-input" placeholder="e.g. Himalayan Escapes" /></div>
                <div class="admin-form-group"><label>Headline Title</label><asp:TextBox ID="txtSlideTitle" runat="server" CssClass="admin-input" placeholder="Slide main title" /></div>
                <div class="admin-form-group"><label>Background Image URL</label><asp:TextBox ID="txtSlideImg" runat="server" CssClass="admin-input" placeholder="https://images.unsplash.com/..." /></div>
            </div>
            <div class="admin-form-grid-3">
                <div class="admin-form-group"><label>Subtitle</label><asp:TextBox ID="txtSlideSub" runat="server" CssClass="admin-input" /></div>
                <div class="admin-form-group"><label>Primary Button Label</label><asp:TextBox ID="txtSlideBtn1" runat="server" CssClass="admin-input" Text="Explore Tours" /></div>
                <div class="admin-form-group"><label>Primary Button Link</label><asp:TextBox ID="txtSlideUrl1" runat="server" CssClass="admin-input" Text="PR Services.aspx" /></div>
            </div>
            <asp:Button ID="btnAddSlide" runat="server" Text="+ Add Hero Slide" CssClass="admin-btn-primary" OnClick="btnAddSlide_Click" CausesValidation="false" style="margin-bottom:16px;" />

            <div class="admin-table-wrap">
                <asp:GridView ID="gvSlides" runat="server" AutoGenerateColumns="False" CssClass="admin-table" GridLines="None" OnRowCommand="gvSlides_RowCommand">
                    <Columns>
                        <asp:TemplateField HeaderText="Banner">
                            <ItemTemplate><img src='<%# DbHelper.ResolveImageUrl(Eval("image_url")) %>' class="table-thumb" style="width:90px;" alt="" /></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Slide Content">
                            <ItemTemplate><b><%# DbHelper.SafeHtml(Eval("title")) %></b><br/><span style="font-size:12px; color:#64748b;"><%# DbHelper.SafeHtml(Eval("tag_text")) %></span></ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="btn1_url" HeaderText="Target URL" />
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnDel" runat="server" CommandName="DelSlide" CommandArgument='<%# Eval("id") %>' CssClass="btn-action btn-action-delete" CausesValidation="false"><i class="fa-solid fa-trash"></i></asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <!-- 3. Team Members & FAQs Split -->
    <div class="admin-form-grid-2" style="gap:22px; align-items:start;">
        <div class="admin-panel">
            <div class="admin-panel-header"><div class="admin-panel-title"><i class="fa-solid fa-people-group"></i><h3>Team Specialists</h3></div></div>
            <div class="admin-panel-body">
                <div class="admin-form-group"><label>Name</label><asp:TextBox ID="txtTeamName" runat="server" CssClass="admin-input" /></div>
                <div class="admin-form-group"><label>Role / Title</label><asp:TextBox ID="txtTeamRole" runat="server" CssClass="admin-input" /></div>
                <div class="admin-form-group"><label>Photo URL</label><asp:TextBox ID="txtTeamPhoto" runat="server" CssClass="admin-input" placeholder="https://..." /></div>
                <div class="admin-form-group"><label>Short Bio</label><asp:TextBox ID="txtTeamBio" runat="server" CssClass="admin-input" /></div>
                <asp:Button ID="btnAddTeam" runat="server" Text="+ Add Member" CssClass="admin-btn-primary" OnClick="btnAddTeam_Click" CausesValidation="false" style="margin-bottom:14px;" />
                <asp:GridView ID="gvTeam" runat="server" AutoGenerateColumns="False" CssClass="admin-table" GridLines="None" OnRowCommand="gvTeam_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="name" HeaderText="Name" />
                        <asp:BoundField DataField="role_title" HeaderText="Role" />
                        <asp:TemplateField HeaderText="">
                            <ItemTemplate><asp:LinkButton ID="b" runat="server" CommandName="DelTeam" CommandArgument='<%# Eval("id") %>' CssClass="btn-action btn-action-delete" CausesValidation="false"><i class="fa-solid fa-trash"></i></asp:LinkButton></ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>

        <div class="admin-panel">
            <div class="admin-panel-header"><div class="admin-panel-title"><i class="fa-solid fa-circle-question"></i><h3>Contact Page FAQs</h3></div></div>
            <div class="admin-panel-body">
                <div class="admin-form-group"><label>Question</label><asp:TextBox ID="txtFaqQ" runat="server" CssClass="admin-input" /></div>
                <div class="admin-form-group"><label>Answer</label><asp:TextBox ID="txtFaqA" runat="server" TextMode="MultiLine" Rows="2" CssClass="admin-textarea" /></div>
                <asp:Button ID="btnAddFaq" runat="server" Text="+ Add FAQ" CssClass="admin-btn-primary" OnClick="btnAddFaq_Click" CausesValidation="false" style="margin-bottom:14px;" />
                <asp:GridView ID="gvFaqs" runat="server" AutoGenerateColumns="False" CssClass="admin-table" GridLines="None" OnRowCommand="gvFaqs_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="question" HeaderText="Question" />
                        <asp:TemplateField HeaderText="">
                            <ItemTemplate><asp:LinkButton ID="b" runat="server" CommandName="DelFaq" CommandArgument='<%# Eval("id") %>' CssClass="btn-action btn-action-delete" CausesValidation="false"><i class="fa-solid fa-trash"></i></asp:LinkButton></ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <!-- 4. Newsletter Subscribers -->
    <div class="admin-panel">
        <div class="admin-panel-header">
            <div class="admin-panel-title"><i class="fa-solid fa-envelope-circle-check"></i><h3>Newsletter Subscribers</h3></div>
            <asp:LinkButton ID="btnExportSubs" runat="server" CssClass="btn-action btn-action-export" OnClick="btnExportSubs_Click"><i class="fa-solid fa-file-csv"></i> Export CSV</asp:LinkButton>
        </div>
        <div class="admin-panel-body" style="padding:0;">
            <asp:GridView ID="gvSubs" runat="server" AutoGenerateColumns="False" CssClass="admin-table" GridLines="None" EmptyDataText="No newsletter subscribers yet." OnRowCommand="gvSubs_RowCommand">
                <Columns>
                    <asp:BoundField DataField="email" HeaderText="Subscriber Email" />
                    <asp:BoundField DataField="subscribed_date" HeaderText="Subscribed On" DataFormatString="{0:dd MMM yyyy}" />
                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate><asp:LinkButton ID="b" runat="server" CommandName="DelSub" CommandArgument='<%# Eval("id") %>' CssClass="btn-action btn-action-delete" CausesValidation="false"><i class="fa-solid fa-trash"></i></asp:LinkButton></ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
