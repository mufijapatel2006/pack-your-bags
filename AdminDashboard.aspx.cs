using System;
using System.Collections.Generic;
using System.Data;
using System.Web.Script.Serialization;
using System.Web.UI;

public partial class AdminDashboard : System.Web.UI.Page
{
    public int TotalTours = 0;
    public int TotalBookings = 0;
    public int TotalHotels = 0;
    public int TotalInquiries = 0;
    public int TotalSubscribers = 0;
    public string TotalRevenueStr = "₹ 0";

    public string DestLabelsJson = "[]";
    public string DestCountsJson = "[]";
    public string StatusLabelsJson = "[]";
    public string StatusCountsJson = "[]";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadMetrics();
            LoadChartData();
            LoadRecentData();
        }
    }

    private void LoadMetrics()
    {
        TotalTours = DbHelper.GetTableCount("service");
        TotalBookings = DbHelper.GetTableCount("booking");
        TotalHotels = DbHelper.GetTableCount("hotels");
        TotalInquiries = DbHelper.GetTableCount("contact");
        TotalSubscribers = DbHelper.GetTableCount("subscribers");

        try
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT total_cost FROM booking WHERE ISNULL(status,'Confirmed') IN ('Confirmed','Completed')");
            decimal total = 0m;
            foreach (DataRow r in dt.Rows)
            {
                total += DbHelper.ParseMoney(r["total_cost"]);
            }
            TotalRevenueStr = DbHelper.FormatCurrency(total);
        }
        catch { }
    }

    private void LoadChartData()
    {
        var js = new JavaScriptSerializer();
        try
        {
            DataTable dtDest = DbHelper.ExecuteQuery(
                "SELECT TOP 6 ISNULL(NULLIF(LTRIM(RTRIM(tour)),''), 'Other') AS dest, COUNT(*) AS cnt FROM booking GROUP BY ISNULL(NULLIF(LTRIM(RTRIM(tour)),''), 'Other') ORDER BY cnt DESC");
            var dLabels = new List<string>();
            var dCounts = new List<int>();
            foreach (DataRow r in dtDest.Rows)
            {
                dLabels.Add(r["dest"].ToString());
                dCounts.Add(Convert.ToInt32(r["cnt"]));
            }
            DestLabelsJson = js.Serialize(dLabels);
            DestCountsJson = js.Serialize(dCounts);

            DataTable dtSt = DbHelper.ExecuteQuery(
                "SELECT ISNULL(NULLIF(LTRIM(RTRIM(status)),''), 'Confirmed') AS st, COUNT(*) AS cnt FROM booking GROUP BY ISNULL(NULLIF(LTRIM(RTRIM(status)),''), 'Confirmed')");
            var sLabels = new List<string>();
            var sCounts = new List<int>();
            foreach (DataRow r in dtSt.Rows)
            {
                sLabels.Add(r["st"].ToString());
                sCounts.Add(Convert.ToInt32(r["cnt"]));
            }
            StatusLabelsJson = js.Serialize(sLabels);
            StatusCountsJson = js.Serialize(sCounts);
        }
        catch { }
    }

    private void LoadRecentData()
    {
        try
        {
            gvRecentBookings.DataSource = DbHelper.ExecuteQuery("SELECT TOP 6 * FROM booking ORDER BY id DESC");
            gvRecentBookings.DataBind();

            gvRecentInquiries.DataSource = DbHelper.ExecuteQuery("SELECT TOP 4 * FROM contact ORDER BY id DESC");
            gvRecentInquiries.DataBind();

            gvRecentFeedback.DataSource = DbHelper.ExecuteQuery("SELECT TOP 4 * FROM feedback WHERE Suggestion IS NOT NULL AND LTRIM(RTRIM(Suggestion)) <> '' ORDER BY id DESC");
            gvRecentFeedback.DataBind();
        }
        catch { }
    }
}
