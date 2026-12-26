using System;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;

public partial class MasterPage3 : System.Web.UI.MasterPage
{
    public string BrandName = "Pack your";
    public string BrandAccent = "Bags";
    public string BrandTagline = "Explore & Discover";
    public string Phone1 = "+91 90677 86124";
    public string Email1 = "info@voyagetravels.com";
    public string Email2 = "support@voyagetravels.com";
    public string WorkingHours = "Mon - Sat: 9:00 AM - 8:00 PM";
    public string AnnouncementText = "";
    public string AnnouncementCode = "";
    public string FooterAbout = "Your trusted travel companion for unforgettable adventures across India and beyond.";
    public string InstagramUrl = "https://www.instagram.com";
    public string FacebookUrl = "https://www.facebook.com";
    public string TwitterUrl = "https://twitter.com";
    public string LinkedinUrl = "https://www.linkedin.com";
    public string YoutubeUrl = "https://www.youtube.com";
    public string WhatsappNumber = "919067786124";

    protected void Page_Load(object sender, EventArgs e)
    {
        LoadSiteSettings();
        if (!IsPostBack)
        {
            LoadFooterTours();
        }
    }

    private void LoadSiteSettings()
    {
        BrandName = DbHelper.GetSetting("brand_name", BrandName);
        BrandAccent = DbHelper.GetSetting("brand_accent", BrandAccent);
        BrandTagline = DbHelper.GetSetting("brand_tagline", BrandTagline);
        Phone1 = DbHelper.GetSetting("phone1", Phone1);
        Email1 = DbHelper.GetSetting("email1", Email1);
        Email2 = DbHelper.GetSetting("email2", Email2);
        WorkingHours = DbHelper.GetSetting("working_hours", WorkingHours);
        AnnouncementText = DbHelper.GetSetting("announcement_text", "");
        AnnouncementCode = DbHelper.GetSetting("announcement_code", "");
        FooterAbout = DbHelper.GetSetting("footer_about", FooterAbout);
        InstagramUrl = DbHelper.GetSetting("instagram_url", InstagramUrl);
        FacebookUrl = DbHelper.GetSetting("facebook_url", FacebookUrl);
        TwitterUrl = DbHelper.GetSetting("twitter_url", TwitterUrl);
        LinkedinUrl = DbHelper.GetSetting("linkedin_url", LinkedinUrl);
        YoutubeUrl = DbHelper.GetSetting("youtube_url", YoutubeUrl);
        WhatsappNumber = DbHelper.GetSetting("whatsapp_number", WhatsappNumber).Replace("+", "").Replace(" ", "");
    }

    private void LoadFooterTours()
    {
        try
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT TOP 6 si, sn FROM service ORDER BY ISNULL(is_featured,1) DESC, si DESC");
            rptFooterTours.DataSource = dt;
            rptFooterTours.DataBind();
        }
        catch
        {
        }
    }

    public string IsActive(string pageName)
    {
        string path = Request.Path ?? "";
        if (path.EndsWith(pageName, StringComparison.OrdinalIgnoreCase))
        {
            return "active";
        }
        if (pageName == "PR Services.aspx" && path.EndsWith("TourDetails.aspx", StringComparison.OrdinalIgnoreCase))
        {
            return "active";
        }
        return "";
    }

    protected void btnSubscribe_Click(object sender, EventArgs e)
    {
        string email = txtNewsletterEmail.Text.Trim();
        if (string.IsNullOrEmpty(email) || !email.Contains("@"))
        {
            lblNewsletterMsg.Text = "<span style='color:#fca5a5;'>Please enter a valid email address.</span>";
            lblNewsletterMsg.Visible = true;
            return;
        }

        try
        {
            DataTable exists = DbHelper.ExecuteQuery("SELECT id FROM subscribers WHERE email = @e",
                new SqlParameter("@e", email));
            if (exists.Rows.Count > 0)
            {
                lblNewsletterMsg.Text = "<span style='color:#fde68a;'><i class='fa-solid fa-check'></i> You're already subscribed!</span>";
            }
            else
            {
                DbHelper.ExecuteNonQuery("INSERT INTO subscribers (email, subscribed_date) VALUES (@e, GETDATE())",
                    new SqlParameter("@e", email));
                lblNewsletterMsg.Text = "<span style='color:#86efac;'><i class='fa-solid fa-check-circle'></i> Subscribed! Watch your inbox for deals.</span>";
                txtNewsletterEmail.Text = "";
            }
            lblNewsletterMsg.Visible = true;
        }
        catch
        {
            lblNewsletterMsg.Text = "<span style='color:#fca5a5;'>Could not subscribe right now. Try again later.</span>";
            lblNewsletterMsg.Visible = true;
        }
    }
}
