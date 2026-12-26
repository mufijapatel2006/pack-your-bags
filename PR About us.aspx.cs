using System;
using System.Data;
using System.Web.UI;

public partial class PR_About_us : System.Web.UI.Page
{
    public string BrandFull = "Pack your Bags";
    public string AboutYears = "10+";
    public string StoryTitle = "Connecting People With The World's Greatest Wonders";
    public string StoryP1 = "";
    public string StoryP2 = "";

    protected void Page_Load(object sender, EventArgs e)
    {
        BrandFull = DbHelper.GetSetting("brand_name", "Pack your") + " " + DbHelper.GetSetting("brand_accent", "Bags");
        AboutYears = DbHelper.GetSetting("about_years", "10+");
        StoryTitle = DbHelper.GetSetting("about_story_title", StoryTitle);
        StoryP1 = DbHelper.GetSetting("about_story_p1", "Founded in 2014, Pack your Bags has grown into a trusted full-service travel management agency.");
        StoryP2 = DbHelper.GetSetting("about_story_p2", "Our philosophy remains constant: impeccable service, ethical hospitality, and transparent value.");

        if (!IsPostBack)
        {
            LoadTeam();
        }
    }

    private void LoadTeam()
    {
        try
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT * FROM team_members ORDER BY ISNULL(display_order,1) ASC, id ASC");
            rptTeam.DataSource = dt;
            rptTeam.DataBind();
        }
        catch { }
    }
}
