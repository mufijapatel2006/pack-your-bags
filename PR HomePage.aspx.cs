using System;
using System.Data;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class PR_HomePage : System.Web.UI.Page
{
    public int totalPackages = 0;
    public int totalHotels = 0;
    public int totalBookingsDisplay = 15000;
    public string avgRatingStr = "4.8";
    public string CtaTitle = "Planning a Family, Honeymoon, or Group Vacation?";
    public string CtaSubtitle = "Get customized holiday packages with instant discounts up to 20% using our seasonal promo codes.";
    public string CtaButtonText = "Plan Custom Trip";

    protected void Page_Load(object sender, EventArgs e)
    {
        CtaTitle = DbHelper.GetSetting("cta_title", CtaTitle);
        CtaSubtitle = DbHelper.GetSetting("cta_subtitle", CtaSubtitle);
        CtaButtonText = DbHelper.GetSetting("cta_button_text", CtaButtonText);

        if (!IsPostBack)
        {
            LoadHeroSlides();
            LoadSearchFilters();
            LoadCoupons();
            LoadFeaturedPackages();
            LoadStats();
            LoadEvents();
            LoadGalleryPreview();
            LoadTestimonials();
        }
    }

    private void LoadHeroSlides()
    {
        try
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT * FROM hero_slides WHERE ISNULL(is_active,1)=1 ORDER BY ISNULL(display_order,1) ASC, id ASC");
            if (dt.Rows.Count == 0)
            {
                dt = new DataTable();
                dt.Columns.Add("tag_text"); dt.Columns.Add("title"); dt.Columns.Add("subtitle");
                dt.Columns.Add("image_url"); dt.Columns.Add("btn1_text"); dt.Columns.Add("btn1_url");
                dt.Columns.Add("btn2_text"); dt.Columns.Add("btn2_url");
                dt.Rows.Add("Discover Wonder", "Experience The World's Most Spectacular Destinations",
                    "All-inclusive travel experiences with luxury stays and authentic memories.",
                    "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=1800&q=85",
                    "Explore Tour Packages", "PR Services.aspx", "Instant Booking", "PR_Booking.aspx");
            }
            rptHeroSlides.DataSource = dt;
            rptHeroSlides.DataBind();
        }
        catch { }
    }

    private void LoadSearchFilters()
    {
        try
        {
            DataTable dtCat = DbHelper.ExecuteQuery("SELECT DISTINCT category FROM service WHERE category IS NOT NULL AND LTRIM(RTRIM(category)) <> '' ORDER BY category ASC");
            ddlCategory.Items.Clear();
            ddlCategory.Items.Add(new ListItem("All Categories", ""));
            foreach (DataRow r in dtCat.Rows)
            {
                ddlCategory.Items.Add(new ListItem(r["category"].ToString(), r["category"].ToString()));
            }
            rptCategoryTabs.DataSource = dtCat;
            rptCategoryTabs.DataBind();

            DataTable dtDept = DbHelper.ExecuteQuery("SELECT DISTINCT dept FROM service WHERE dept IS NOT NULL AND LTRIM(RTRIM(dept)) <> '' ORDER BY dept ASC");
            ddlDeparture.Items.Clear();
            ddlDeparture.Items.Add(new ListItem("All Cities (Any)", ""));
            foreach (DataRow r in dtDept.Rows)
            {
                ddlDeparture.Items.Add(new ListItem(r["dept"].ToString(), r["dept"].ToString()));
            }
        }
        catch { }
    }

    private void LoadCoupons()
    {
        try
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT TOP 3 * FROM coupons WHERE ISNULL(is_active,1)=1 ORDER BY discount_percent DESC");
            if (dt.Rows.Count > 0)
            {
                rptCoupons.DataSource = dt;
                rptCoupons.DataBind();
                pnlCoupons.Visible = true;
            }
            else
            {
                pnlCoupons.Visible = false;
            }
        }
        catch
        {
            pnlCoupons.Visible = false;
        }
    }

    private void LoadFeaturedPackages()
    {
        try
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT * FROM service WHERE ISNULL(is_featured,1)=1 ORDER BY si DESC");
            rptFeaturedPackages.DataSource = dt;
            rptFeaturedPackages.DataBind();
            totalPackages = DbHelper.GetTableCount("service");
        }
        catch { }
    }

    private void LoadStats()
    {
        totalPackages = DbHelper.GetTableCount("service");
        totalHotels = DbHelper.GetTableCount("hotels");
        int realBookings = DbHelper.GetTableCount("booking");
        totalBookingsDisplay = realBookings;
        try
        {
            object avg = DbHelper.ExecuteScalar("SELECT AVG(CAST(ISNULL(rating,5) AS FLOAT)) FROM feedback");
            if (avg != null && avg != DBNull.Value)
            {
                double val = Convert.ToDouble(avg);
                if (val > 0) avgRatingStr = val.ToString("0.0");
            }
        }
        catch { }
    }

    private void LoadEvents()
    {
        try
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT TOP 3 * FROM event ORDER BY ei DESC");
            if (dt.Rows.Count > 0)
            {
                rptEvents.DataSource = dt;
                rptEvents.DataBind();
                pnlEvents.Visible = true;
            }
            else
            {
                pnlEvents.Visible = false;
            }
        }
        catch
        {
            pnlEvents.Visible = false;
        }
    }

    private void LoadGalleryPreview()
    {
        try
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT TOP 4 * FROM galary ORDER BY gi DESC");
            rptHomeGallery.DataSource = dt;
            rptHomeGallery.DataBind();
        }
        catch { }
    }

    private void LoadTestimonials()
    {
        try
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT TOP 3 * FROM feedback WHERE Suggestion IS NOT NULL AND LTRIM(RTRIM(Suggestion)) <> '' ORDER BY id DESC");
            if (dt.Rows.Count == 0)
            {
                dt = new DataTable();
                dt.Columns.Add("name");
                dt.Columns.Add("stastify");
                dt.Columns.Add("Suggestion");
                dt.Columns.Add("rating");
                dt.Rows.Add("Rahul Sharma", "Yes", "The Shimla & Manali holiday package was beyond our expectations! Perfect hotels, delicious food, and a very polite tour driver.", 5);
                dt.Rows.Add("Ananya Deshmukh", "Yes", "Booked our honeymoon trip to Andaman with Pack your Bags. Everything from airport pickup to beach resorts was flawlessly organized.", 5);
                dt.Rows.Add("Vikram Patil", "Yes", "Best travel agency experience! Transparent pricing, no surprise fees, and great local recommendations in Rishikesh.", 5);
            }
            rptTestimonials.DataSource = dt;
            rptTestimonials.DataBind();
        }
        catch { }
    }

    public string RenderInclusions(object incObj, int maxItems)
    {
        if (incObj == null || incObj == DBNull.Value) return "";
        string raw = incObj.ToString().Trim();
        if (string.IsNullOrEmpty(raw)) return "";
        string[] parts = raw.Split(new char[] { ',' }, StringSplitOptions.RemoveEmptyEntries);
        var sb = new StringBuilder();
        int count = Math.Min(parts.Length, maxItems);
        for (int i = 0; i < count; i++)
        {
            sb.AppendFormat("<span class='inclusion-tag'><i class='fa-solid fa-check'></i> {0}</span>",
                DbHelper.SafeHtml(parts[i].Trim()));
        }
        return sb.ToString();
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        string url = "PR Services.aspx?";
        if (!string.IsNullOrEmpty(txtSearchDest.Text.Trim()))
            url += "dest=" + Server.UrlEncode(txtSearchDest.Text.Trim()) + "&";
        if (!string.IsNullOrEmpty(ddlCategory.SelectedValue))
            url += "category=" + Server.UrlEncode(ddlCategory.SelectedValue) + "&";
        if (!string.IsNullOrEmpty(ddlDeparture.SelectedValue))
            url += "dept=" + Server.UrlEncode(ddlDeparture.SelectedValue) + "&";
        if (!string.IsNullOrEmpty(ddlSeason.SelectedValue))
            url += "season=" + Server.UrlEncode(ddlSeason.SelectedValue) + "&";
        Response.Redirect(url.TrimEnd('&', '?'));
    }
}
