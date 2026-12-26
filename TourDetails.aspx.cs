using System;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;

public partial class TourDetails : System.Web.UI.Page
{
    public int TourId = 0;
    public string TourName = "";
    public string TourDesc = "";
    public string TourDept = "";
    public string TourFDate = "";
    public string TourTDate = "";
    public string TourImage = "";
    public string TourCategory = "Holiday";
    public string TourDuration = "5 Days / 4 Nights";
    public string TourSeason = "All Year";
    public string TourRating = "4.8";
    public int DiscountPct = 0;
    public int MaxSeats = 30;
    public string OriginalPriceStr = "₹ 0";
    public string FinalPriceStr = "₹ 0";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            int.TryParse(Request.QueryString["id"], out TourId);
            if (TourId <= 0)
            {
                ShowNotFound();
                return;
            }
            LoadTour();
        }
    }

    private void ShowNotFound()
    {
        pnlTour.Visible = false;
        pnlNotFound.Visible = true;
    }

    private void LoadTour()
    {
        try
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT * FROM service WHERE si = @id", new SqlParameter("@id", TourId));
            if (dt.Rows.Count == 0)
            {
                ShowNotFound();
                return;
            }

            DataRow r = dt.Rows[0];
            TourName = r["sn"].ToString();
            TourDesc = r["sd"].ToString();
            TourDept = r["dept"].ToString();
            TourFDate = r["fdate"].ToString();
            TourTDate = r["tdate"].ToString();
            TourImage = DbHelper.ResolveImageUrl(r["img"]);
            TourCategory = r["category"] != DBNull.Value && !string.IsNullOrWhiteSpace(r["category"].ToString()) ? r["category"].ToString() : "Holiday";
            TourDuration = r["duration_text"] != DBNull.Value && !string.IsNullOrWhiteSpace(r["duration_text"].ToString()) ? r["duration_text"].ToString() : "5 Days / 4 Nights";
            TourSeason = r["season"] != DBNull.Value && !string.IsNullOrWhiteSpace(r["season"].ToString()) ? r["season"].ToString() : "All Year";
            TourRating = r["rating"] != DBNull.Value ? r["rating"].ToString() : "4.8";
            if (r["discount_percent"] != DBNull.Value) int.TryParse(r["discount_percent"].ToString(), out DiscountPct);
            if (r["max_seats"] != DBNull.Value) int.TryParse(r["max_seats"].ToString(), out MaxSeats);

            OriginalPriceStr = DbHelper.FormatCurrency(r["cost"]);
            FinalPriceStr = DbHelper.GetDiscountedPrice(r["cost"], DiscountPct);
            Page.Title = TourName + " - Pack your Bags";

            // Inclusions
            string incRaw = r["inclusions"] != DBNull.Value ? r["inclusions"].ToString() : "Hotel Stay,Daily Breakfast,Sightseeing Cab,Tour Guide";
            var sbInc = new StringBuilder();
            foreach (string part in incRaw.Split(new char[] { ',' }, StringSplitOptions.RemoveEmptyEntries))
            {
                sbInc.AppendFormat("<div class='inc-box'><i class='fa-solid fa-circle-check'></i> {0}</div>", DbHelper.SafeHtml(part.Trim()));
            }
            litInclusions.Text = sbInc.ToString();

            // Itinerary
            string itinRaw = r["itinerary"] != DBNull.Value ? r["itinerary"].ToString().Trim() : "";
            if (!string.IsNullOrEmpty(itinRaw))
            {
                var sbItin = new StringBuilder();
                string[] lines = itinRaw.Split(new char[] { '|', '\n' }, StringSplitOptions.RemoveEmptyEntries);
                int dayNum = 1;
                foreach (string line in lines)
                {
                    string clean = line.Trim();
                    if (string.IsNullOrEmpty(clean)) continue;
                    string label = "Day " + dayNum;
                    string text = clean;
                    int colonIdx = clean.IndexOf(':');
                    if (colonIdx > 0 && colonIdx <= 12 && clean.StartsWith("Day", StringComparison.OrdinalIgnoreCase))
                    {
                        label = clean.Substring(0, colonIdx).Trim();
                        text = clean.Substring(colonIdx + 1).Trim();
                    }
                    sbItin.AppendFormat("<div class='itinerary-item'><span class='day-badge'>{0}</span><p style='font-size:14.5px; color:#334155; line-height:1.6;'>{1}</p></div>",
                        DbHelper.SafeHtml(label), DbHelper.SafeHtml(text));
                    dayNum++;
                }
                litItinerary.Text = sbItin.ToString();
                pnlItinerary.Visible = true;
            }
            else
            {
                pnlItinerary.Visible = false;
            }

            // Linked partner hotels
            DataTable dtHotels = DbHelper.ExecuteQuery(
                "SELECT TOP 3 * FROM hotels WHERE linked_tour LIKE @t OR location LIKE @t",
                new SqlParameter("@t", "%" + TourName + "%"));
            if (dtHotels.Rows.Count > 0)
            {
                rptLinkedHotels.DataSource = dtHotels;
                rptLinkedHotels.DataBind();
                pnlPartnerHotels.Visible = true;
            }

            // Related tours
            DataTable dtRel = DbHelper.ExecuteQuery(
                "SELECT TOP 3 * FROM service WHERE si <> @id ORDER BY CASE WHEN category = @cat THEN 0 ELSE 1 END, si DESC",
                new SqlParameter("@id", TourId),
                new SqlParameter("@cat", TourCategory));
            if (dtRel.Rows.Count > 0)
            {
                rptRelated.DataSource = dtRel;
                rptRelated.DataBind();
                pnlRelated.Visible = true;
            }
        }
        catch
        {
            ShowNotFound();
        }
    }
}
