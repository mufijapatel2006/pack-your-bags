using System;
using System.Data;
using System.Web.UI;

public partial class PR_Galary : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadGallery();
        }
    }

    private void LoadGallery()
    {
        try
        {
            DataTable dtCats = DbHelper.ExecuteQuery("SELECT DISTINCT category FROM galary WHERE category IS NOT NULL AND LTRIM(RTRIM(category)) <> '' ORDER BY category ASC");
            rptGalCats.DataSource = dtCats;
            rptGalCats.DataBind();

            DataTable dt = DbHelper.ExecuteQuery("SELECT * FROM galary ORDER BY gi DESC");
            rptGallery.DataSource = dt;
            rptGallery.DataBind();
        }
        catch { }
    }
}
