using System;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AdminSettings : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadSettings();
            BindAllLists();
        }
    }

    private void LoadSettings()
    {
        txtBrandName.Text = DbHelper.GetSetting("brand_name", "Pack your");
        txtBrandAccent.Text = DbHelper.GetSetting("brand_accent", "Bags");
        txtTagline.Text = DbHelper.GetSetting("brand_tagline", "Explore & Discover");
        txtPhone1.Text = DbHelper.GetSetting("phone1", "");
        txtWhatsapp.Text = DbHelper.GetSetting("whatsapp_number", "");
        txtEmail1.Text = DbHelper.GetSetting("email1", "");
        txtAnnouncement.Text = DbHelper.GetSetting("announcement_text", "");
        txtAnnCode.Text = DbHelper.GetSetting("announcement_code", "");
        txtCtaTitle.Text = DbHelper.GetSetting("cta_title", "");
        txtCtaSub.Text = DbHelper.GetSetting("cta_subtitle", "");
        txtAddress.Text = DbHelper.GetSetting("address", "");
        txtHours.Text = DbHelper.GetSetting("working_hours", "");
        txtFooterAbout.Text = DbHelper.GetSetting("footer_about", "");
        txtAboutTitle.Text = DbHelper.GetSetting("about_story_title", "");
        txtAboutYears.Text = DbHelper.GetSetting("about_years", "");
        txtAboutP1.Text = DbHelper.GetSetting("about_story_p1", "");
    }

    private void BindAllLists()
    {
        gvSlides.DataSource = DbHelper.ExecuteQuery("SELECT * FROM hero_slides ORDER BY ISNULL(display_order,1) ASC, id DESC");
        gvSlides.DataBind();

        gvTeam.DataSource = DbHelper.ExecuteQuery("SELECT * FROM team_members ORDER BY ISNULL(display_order,1) ASC, id DESC");
        gvTeam.DataBind();

        gvFaqs.DataSource = DbHelper.ExecuteQuery("SELECT * FROM faqs ORDER BY ISNULL(display_order,1) ASC, id DESC");
        gvFaqs.DataBind();

        gvSubs.DataSource = DbHelper.ExecuteQuery("SELECT * FROM subscribers ORDER BY id DESC");
        gvSubs.DataBind();
    }

    protected void btnSaveSettings_Click(object sender, EventArgs e)
    {
        try
        {
            DbHelper.SaveSetting("brand_name", txtBrandName.Text.Trim());
            DbHelper.SaveSetting("brand_accent", txtBrandAccent.Text.Trim());
            DbHelper.SaveSetting("brand_tagline", txtTagline.Text.Trim());
            DbHelper.SaveSetting("phone1", txtPhone1.Text.Trim());
            DbHelper.SaveSetting("whatsapp_number", txtWhatsapp.Text.Trim());
            DbHelper.SaveSetting("email1", txtEmail1.Text.Trim());
            DbHelper.SaveSetting("announcement_text", txtAnnouncement.Text.Trim());
            DbHelper.SaveSetting("announcement_code", txtAnnCode.Text.Trim().ToUpper());
            DbHelper.SaveSetting("cta_title", txtCtaTitle.Text.Trim());
            DbHelper.SaveSetting("cta_subtitle", txtCtaSub.Text.Trim());
            DbHelper.SaveSetting("address", txtAddress.Text.Trim());
            DbHelper.SaveSetting("working_hours", txtHours.Text.Trim());
            DbHelper.SaveSetting("footer_about", txtFooterAbout.Text.Trim());
            DbHelper.SaveSetting("about_story_title", txtAboutTitle.Text.Trim());
            DbHelper.SaveSetting("about_years", txtAboutYears.Text.Trim());
            DbHelper.SaveSetting("about_story_p1", txtAboutP1.Text.Trim());
            ShowAlert("All global website settings saved & published live!", true);
        }
        catch (Exception ex) { ShowAlert("Error: " + DbHelper.SafeHtml(ex.Message), false); }
    }

    protected void btnAddSlide_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(txtSlideTitle.Text) || string.IsNullOrWhiteSpace(txtSlideImg.Text))
        {
            ShowAlert("Please provide both Slide Title and Image URL.", false); return;
        }
        DbHelper.ExecuteNonQuery(@"INSERT INTO hero_slides (tag_text, title, subtitle, image_url, btn1_text, btn1_url, btn2_text, btn2_url, display_order, is_active)
            VALUES (@t,@title,@sub,@img,@b1,@u1,'Book Now','PR_Booking.aspx',1,1)",
            new SqlParameter("@t", txtSlideTag.Text.Trim()),
            new SqlParameter("@title", txtSlideTitle.Text.Trim()),
            new SqlParameter("@sub", txtSlideSub.Text.Trim()),
            new SqlParameter("@img", txtSlideImg.Text.Trim()),
            new SqlParameter("@b1", txtSlideBtn1.Text.Trim()),
            new SqlParameter("@u1", txtSlideUrl1.Text.Trim()));
        txtSlideTag.Text = ""; txtSlideTitle.Text = ""; txtSlideSub.Text = ""; txtSlideImg.Text = "";
        ShowAlert("New hero slide added to homepage carousel!", true);
        BindAllLists();
    }

    protected void gvSlides_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "DelSlide")
        {
            DbHelper.ExecuteNonQuery("DELETE FROM hero_slides WHERE id=@id", new SqlParameter("@id", Convert.ToInt32(e.CommandArgument)));
            BindAllLists();
        }
    }

    protected void btnAddTeam_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(txtTeamName.Text)) return;
        string photo = string.IsNullOrWhiteSpace(txtTeamPhoto.Text)
            ? "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=600&q=80" : txtTeamPhoto.Text.Trim();
        DbHelper.ExecuteNonQuery("INSERT INTO team_members (name, role_title, bio, photo_url, display_order) VALUES (@n,@r,@b,@p,1)",
            new SqlParameter("@n", txtTeamName.Text.Trim()),
            new SqlParameter("@r", txtTeamRole.Text.Trim()),
            new SqlParameter("@b", txtTeamBio.Text.Trim()),
            new SqlParameter("@p", photo));
        txtTeamName.Text = ""; txtTeamRole.Text = ""; txtTeamBio.Text = ""; txtTeamPhoto.Text = "";
        ShowAlert("Team specialist added!", true);
        BindAllLists();
    }

    protected void gvTeam_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "DelTeam")
        {
            DbHelper.ExecuteNonQuery("DELETE FROM team_members WHERE id=@id", new SqlParameter("@id", Convert.ToInt32(e.CommandArgument)));
            BindAllLists();
        }
    }

    protected void btnAddFaq_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(txtFaqQ.Text) || string.IsNullOrWhiteSpace(txtFaqA.Text)) return;
        DbHelper.ExecuteNonQuery("INSERT INTO faqs (question, answer, display_order) VALUES (@q,@a,1)",
            new SqlParameter("@q", txtFaqQ.Text.Trim()), new SqlParameter("@a", txtFaqA.Text.Trim()));
        txtFaqQ.Text = ""; txtFaqA.Text = "";
        ShowAlert("FAQ added!", true);
        BindAllLists();
    }

    protected void gvFaqs_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "DelFaq")
        {
            DbHelper.ExecuteNonQuery("DELETE FROM faqs WHERE id=@id", new SqlParameter("@id", Convert.ToInt32(e.CommandArgument)));
            BindAllLists();
        }
    }

    protected void gvSubs_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "DelSub")
        {
            DbHelper.ExecuteNonQuery("DELETE FROM subscribers WHERE id=@id", new SqlParameter("@id", Convert.ToInt32(e.CommandArgument)));
            BindAllLists();
        }
    }

    protected void btnExportSubs_Click(object sender, EventArgs e)
    {
        DataTable dt = DbHelper.ExecuteQuery("SELECT email, subscribed_date FROM subscribers ORDER BY id DESC");
        var sb = new StringBuilder();
        sb.AppendLine("Email,SubscribedDate");
        foreach (DataRow r in dt.Rows)
            sb.AppendLine(DbHelper.ToCsvField(r["email"]) + "," + DbHelper.ToCsvField(r["subscribed_date"]));
        Response.Clear();
        Response.ContentType = "text/csv";
        Response.AddHeader("Content-Disposition", "attachment;filename=voyage_subscribers.csv");
        Response.Write(sb.ToString());
        Response.End();
    }

    private void ShowAlert(string msg, bool ok)
    {
        lblMsg.Text = "<div class='admin-alert " + (ok ? "admin-alert-success" : "admin-alert-danger") + "'>" + msg + "</div>";
        lblMsg.Visible = true;
    }
}
