<%@ Page Title="About Us - Pack your Bags" Language="C#" MasterPageFile="~/MasterPage3.master" AutoEventWireup="true" CodeFile="PR About us.aspx.cs" Inherits="PR_About_us" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .about-section { max-width: 1240px; margin: 0 auto 70px; padding: 0 20px; }
        .about-story-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 48px; align-items: center; margin-bottom: 70px; }
        .about-img-wrap { position: relative; }
        .about-img-wrap img { width: 100%; height: 440px; object-fit: cover; border-radius: var(--radius-lg); box-shadow: var(--shadow-xl); }
        .experience-badge {
            position: absolute; bottom: -20px; right: -16px;
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
            color: #ffffff; padding: 24px; border-radius: var(--radius-md);
            box-shadow: var(--shadow-lg); text-align: center;
        }
        .experience-badge h3 { font-size: 36px; font-weight: 800; color: var(--accent); line-height: 1; }
        .experience-badge span { font-size: 12.5px; font-weight: 700; text-transform: uppercase; letter-spacing: 1px; }
        .team-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: 26px; }
        .team-card {
            background: #ffffff; border-radius: var(--radius-md); overflow: hidden;
            box-shadow: var(--shadow-sm); border: 1px solid var(--border);
            text-align: center; padding-bottom: 22px; transition: var(--transition);
        }
        .team-card:hover { transform: translateY(-7px); box-shadow: var(--shadow-lg); }
        .team-card img { width: 100%; height: 250px; object-fit: cover; }
        .team-card h4 { font-size: 18px; font-weight: 800; color: var(--dark); margin: 16px 0 4px; }
        .team-card .role { font-size: 13px; color: var(--primary); font-weight: 700; display: block; margin-bottom: 8px; }
        .team-card p { font-size: 13px; color: var(--text-soft); padding: 0 18px; line-height: 1.5; }
        @media (max-width: 900px) {
            .about-story-grid { grid-template-columns: 1fr; }
            .experience-badge { right: 12px; bottom: 12px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="page-banner">
        <h1>About <%: BrandFull %></h1>
        <p>Pioneering exceptional travel experiences, cultural discovery, and unforgettable holiday memories.</p>
        <div class="breadcrumbs">
            <a href="PR HomePage.aspx">Home</a> &bull; <span>About Us</span>
        </div>
    </div>

    <div class="about-section">
        <div class="about-story-grid reveal visible">
            <div class="about-img-wrap">
                <img src="https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?auto=format&fit=crop&w=1000&q=80" alt="Our Travel Journey" />
                <div class="experience-badge">
                    <h3><%: AboutYears %></h3>
                    <span>Years of<br />Excellence</span>
                </div>
            </div>

            <div>
                <span class="section-tag"><i class="fa-solid fa-compass"></i> Our Journey &amp; Passion</span>
                <h2 style="font-family:'Playfair Display',Georgia,serif; font-size:34px; font-weight:700; color:var(--dark); margin:12px 0 18px; line-height:1.2;">
                    <%: StoryTitle %>
                </h2>
                <p style="font-size:15.5px; color:#475569; margin-bottom:16px; line-height:1.75;"><%: StoryP1 %></p>
                <p style="font-size:15.5px; color:#475569; margin-bottom:26px; line-height:1.75;"><%: StoryP2 %></p>
                <div style="display:flex; gap:14px; flex-wrap:wrap;">
                    <a href="PR Services.aspx" class="btn-primary-hero" style="font-size:14.5px; padding:12px 26px;">Explore Our Tours</a>
                    <a href="PR Contact.aspx" class="btn-outline-sm" style="padding:12px 24px; font-size:14.5px;">Get In Touch</a>
                </div>
            </div>
        </div>

        <div style="margin-bottom: 70px;">
            <div class="section-header reveal">
                <span class="section-tag"><i class="fa-solid fa-heart"></i> Core Principles</span>
                <h2 class="section-title">The Values That Guide Every Tour</h2>
            </div>

            <div class="features-grid">
                <div class="feature-card reveal">
                    <div class="feature-icon-wrapper feature-icon-1"><i class="fa-solid fa-shield-halved"></i></div>
                    <h3>Safety &amp; Well-being First</h3>
                    <p>Verified transport drivers, trusted resorts, and 24/7 on-call assistance throughout every itinerary.</p>
                </div>
                <div class="feature-card reveal">
                    <div class="feature-icon-wrapper feature-icon-2"><i class="fa-solid fa-leaf"></i></div>
                    <h3>Responsible Tourism</h3>
                    <p>Committed to sustainable tourism supporting local communities and preserving natural ecosystems.</p>
                </div>
                <div class="feature-card reveal">
                    <div class="feature-icon-wrapper feature-icon-3"><i class="fa-solid fa-handshake"></i></div>
                    <h3>Zero Hidden Costs</h3>
                    <p>Complete price transparency with stays, meals, permits, and guides clearly listed upfront.</p>
                </div>
                <div class="feature-card reveal">
                    <div class="feature-icon-wrapper feature-icon-4"><i class="fa-solid fa-award"></i></div>
                    <h3>Curated Excellence</h3>
                    <p>Every destination package is personally vetted by our trip designers for lasting memories.</p>
                </div>
            </div>
        </div>

        <div>
            <div class="section-header reveal">
                <span class="section-tag"><i class="fa-solid fa-people-group"></i> Our Tour Specialists</span>
                <h2 class="section-title">Meet The Experts Behind Your Journey</h2>
                <p class="section-desc">Managed dynamically from our admin portal — real people dedicated to your seamless trip.</p>
            </div>

            <div class="team-grid">
                <asp:Repeater ID="rptTeam" runat="server">
                    <ItemTemplate>
                        <div class="team-card reveal">
                            <img src='<%# DbHelper.ResolveImageUrl(Eval("photo_url")) %>' alt='<%# DbHelper.SafeAttr(Eval("name")) %>' onerror="this.src='https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=600&q=80';" />
                            <h4><%# DbHelper.SafeHtml(Eval("name")) %></h4>
                            <span class="role"><%# DbHelper.SafeHtml(Eval("role_title")) %></span>
                            <p><%# DbHelper.SafeHtml(Eval("bio")) %></p>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </div>
</asp:Content>
