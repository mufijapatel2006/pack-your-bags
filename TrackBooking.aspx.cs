using System;
using System.Data;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI;

public partial class TrackBooking : System.Web.UI.Page
{
    public string DisplayRef = "";
    public string StatusText = "Confirmed";
    public string StatusBadgeCss = "badge-confirmed";
    public string BookingDateStr = "";
    public string TotalCostStr = "₹ 0";
    public string PaymentMode = "Pay at Office";
    public string PassengerName = "";
    public string TourName = "";
    public string LivingFrom = "";
    public string GoingTo = "";
    public string Duration = "";
    public string MembersText = "";
    public string ContactInfo = "";
    public string CouponUsed = "";
    public string DiscountStr = "₹ 0";
    public string AadharNo = "";
    public string Step2Class = "active";
    public string Step2Icon = "fa-clipboard-check";
    public string Step2Label = "Confirmed";
    public string Step3Class = "";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack && Request.QueryString["ref"] != null)
        {
            txtRefId.Text = Request.QueryString["ref"];
        }
    }

    protected void btnTrack_Click(object sender, EventArgs e)
    {
        lblMsg.Visible = false;
        pnlResult.Visible = false;

        string refInput = txtRefId.Text.Trim();
        string verify = txtVerify.Text.Trim();
        if (string.IsNullOrEmpty(refInput) || string.IsNullOrEmpty(verify))
        {
            ShowError("Please enter both your Booking Reference ID and registered Phone or Email.");
            return;
        }

        // Extract numeric ID from VOYAGE-2026-0005 or plain 5
        Match m = Regex.Match(refInput, @"(\d+)$");
        int bookingId = 0;
        if (!m.Success || !int.TryParse(m.Groups[1].Value, out bookingId))
        {
            ShowError("Invalid Booking Reference ID format. Example: VOYAGE-2026-0005 or 5.");
            return;
        }

        try
        {
            DataTable dt = DbHelper.ExecuteQuery(
                "SELECT * FROM booking WHERE id = @id AND (LOWER(LTRIM(RTRIM(ISNULL(email,'')))) = LOWER(@v) OR LTRIM(RTRIM(ISNULL(cont,''))) = @v)",
                new SqlParameter("@id", bookingId),
                new SqlParameter("@v", verify));

            if (dt.Rows.Count == 0)
            {
                ShowError("No booking matched Reference #" + bookingId + " with that phone/email. Please double-check your details.");
                return;
            }

            DataRow r = dt.Rows[0];
            DisplayRef = "VOYAGE-" + (r["booking_date"] != DBNull.Value ? Convert.ToDateTime(r["booking_date"]).Year : DateTime.Now.Year) + "-" + bookingId.ToString("D4");
            StatusText = r["status"] != DBNull.Value ? r["status"].ToString() : "Confirmed";
            StatusBadgeCss = DbHelper.StatusBadgeClass(StatusText);
            BookingDateStr = r["booking_date"] != DBNull.Value ? Convert.ToDateTime(r["booking_date"]).ToString("dd MMM yyyy, hh:mm tt") : "N/A";
            TotalCostStr = DbHelper.FormatCurrency(r["total_cost"]);
            PaymentMode = r["payment_mode"] != DBNull.Value && !string.IsNullOrEmpty(r["payment_mode"].ToString()) ? r["payment_mode"].ToString() : "Pay at Office";
            PassengerName = r["name"].ToString();
            TourName = r["tour"] != DBNull.Value ? r["tour"].ToString() : "Custom Tour";
            LivingFrom = r["living"].ToString();
            GoingTo = r["going"].ToString();
            Duration = r["duration"].ToString();
            MembersText = r["member"].ToString() + " Total (Adults: " + r["adult"] + ", Children: " + r["child"] + ")";
            ContactInfo = r["cont"].ToString() + " / " + r["email"].ToString();
            CouponUsed = r["coupon_code"] != DBNull.Value ? r["coupon_code"].ToString() : "";
            DiscountStr = DbHelper.FormatCurrency(r["discount_amount"]);
            AadharNo = r["adhar"] != DBNull.Value ? r["adhar"].ToString() : "N/A";

            string st = StatusText.ToLower();
            if (st == "cancelled")
            {
                Step2Class = "cancelled";
                Step2Icon = "fa-xmark";
                Step2Label = "Cancelled";
                Step3Class = "";
            }
            else if (st == "completed")
            {
                Step2Class = "done";
                Step2Icon = "fa-check";
                Step2Label = "Confirmed";
                Step3Class = "done";
            }
            else if (st == "pending")
            {
                Step2Class = "active";
                Step2Icon = "fa-hourglass-half";
                Step2Label = "Pending Review";
                Step3Class = "";
            }
            else
            {
                Step2Class = "done";
                Step2Icon = "fa-check";
                Step2Label = "Confirmed";
                Step3Class = "active";
            }

            pnlResult.Visible = true;
        }
        catch (Exception ex)
        {
            ShowError("Could not look up booking: " + DbHelper.SafeHtml(ex.Message));
        }
    }

    private void ShowError(string msg)
    {
        lblMsg.Text = "<div class='admin-alert admin-alert-danger' style='margin-bottom:18px;'><i class='fa-solid fa-circle-exclamation'></i> " + msg + "</div>";
        lblMsg.Visible = true;
    }
}
