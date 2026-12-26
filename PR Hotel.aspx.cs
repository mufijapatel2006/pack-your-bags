using System;
using System.Data;
using System.Text;
using System.Web.UI;

public partial class PR_Hotel : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadHotels();
        }
    }

    private void LoadHotels()
    {
        try
        {
            DataTable dtCats = DbHelper.ExecuteQuery("SELECT DISTINCT category FROM hotels WHERE category IS NOT NULL AND LTRIM(RTRIM(category)) <> '' ORDER BY category ASC");
            rptHotelCats.DataSource = dtCats;
            rptHotelCats.DataBind();

            DataTable dt = DbHelper.ExecuteQuery("SELECT * FROM hotels ORDER BY ISNULL(is_featured,1) DESC, star_rating DESC, id DESC");
            rptHotels.DataSource = dt;
            rptHotels.DataBind();
        }
        catch { }
    }

    public string RenderAmenities(object rawObj)
    {
        if (rawObj == null || rawObj == DBNull.Value) return "";
        string[] parts = rawObj.ToString().Split(new char[] { ',' }, StringSplitOptions.RemoveEmptyEntries);
        var sb = new StringBuilder();
        for (int i = 0; i < Math.Min(parts.Length, 5); i++)
        {
            sb.AppendFormat("<span class='amenity-chip'><i class='fa-solid fa-check' style='color:var(--teal);'></i> {0}</span>",
                DbHelper.SafeHtml(parts[i].Trim()));
        }
        return sb.ToString();
    }
}
