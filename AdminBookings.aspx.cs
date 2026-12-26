using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AdminBookings : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString["search"] != null) txtSearch.Text = Request.QueryString["search"];
            LoadBookings();
        }
    }

    private DataTable GetFilteredBookings()
    {
        string search = txtSearch.Text.Trim();
        string status = ddlStatusFilter.SelectedValue;
        string query = "SELECT * FROM booking WHERE 1=1";
        var prms = new List<SqlParameter>();

        if (!string.IsNullOrEmpty(search))
        {
            query += " AND (name LIKE @search OR cont LIKE @search OR email LIKE @search OR ISNULL(tour,'') LIKE @search)";
            prms.Add(new SqlParameter("@search", "%" + search + "%"));
        }
        if (!string.IsNullOrEmpty(status))
        {
            query += " AND status = @status";
            prms.Add(new SqlParameter("@status", status));
        }
        query += " ORDER BY id DESC";
        return DbHelper.ExecuteQuery(query, prms.ToArray());
    }

    private void LoadBookings()
    {
        try
        {
            DataTable dt = GetFilteredBookings();
            gvBookings.DataSource = dt;
            gvBookings.DataBind();
            litCount.Text = "Total: <b>" + dt.Rows.Count + "</b>";
        }
        catch (Exception ex)
        {
            ShowAlert("Error loading bookings: " + DbHelper.SafeHtml(ex.Message), false);
        }
    }

    protected void btnFilter_Click(object sender, EventArgs e) { LoadBookings(); }
    protected void btnReset_Click(object sender, EventArgs e) { txtSearch.Text = ""; ddlStatusFilter.SelectedIndex = 0; LoadBookings(); }

    protected void btnExportCsv_Click(object sender, EventArgs e)
    {
        DataTable dt = GetFilteredBookings();
        var sb = new StringBuilder();
        sb.AppendLine("ID,Name,Phone,Email,Tour,From,To,Duration,Adults,Children,Members,Coupon,Discount,TotalCost,PaymentMode,Status,BookingDate");
        foreach (DataRow r in dt.Rows)
        {
            sb.Append(DbHelper.ToCsvField(r["id"])).Append(",");
            sb.Append(DbHelper.ToCsvField(r["name"])).Append(",");
            sb.Append(DbHelper.ToCsvField(r["cont"])).Append(",");
            sb.Append(DbHelper.ToCsvField(r["email"])).Append(",");
            sb.Append(DbHelper.ToCsvField(r["tour"])).Append(",");
            sb.Append(DbHelper.ToCsvField(r["living"])).Append(",");
            sb.Append(DbHelper.ToCsvField(r["going"])).Append(",");
            sb.Append(DbHelper.ToCsvField(r["duration"])).Append(",");
            sb.Append(DbHelper.ToCsvField(r["adult"])).Append(",");
            sb.Append(DbHelper.ToCsvField(r["child"])).Append(",");
            sb.Append(DbHelper.ToCsvField(r["member"])).Append(",");
            sb.Append(DbHelper.ToCsvField(r["coupon_code"])).Append(",");
            sb.Append(DbHelper.ToCsvField(r["discount_amount"])).Append(",");
            sb.Append(DbHelper.ToCsvField(r["total_cost"])).Append(",");
            sb.Append(DbHelper.ToCsvField(r["payment_mode"])).Append(",");
            sb.Append(DbHelper.ToCsvField(r["status"])).Append(",");
            sb.AppendLine(DbHelper.ToCsvField(r["booking_date"]));
        }
        Response.Clear();
        Response.ContentType = "text/csv";
        Response.AddHeader("Content-Disposition", "attachment;filename=voyage_bookings_" + DateTime.Now.ToString("yyyyMMdd") + ".csv");
        Response.Write(sb.ToString());
        Response.End();
    }

    protected void gvBookings_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "ViewInvoice")
        {
            int id = Convert.ToInt32(e.CommandArgument);
            DataTable dt = DbHelper.ExecuteQuery("SELECT * FROM booking WHERE id=@id", new SqlParameter("@id", id));
            if (dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                litModalRef.Text = "VOYAGE-" + DateTime.Now.Year + "-" + id.ToString("D4");
                litModalStatus.Text = r["status"].ToString();
                litModalTotal.Text = DbHelper.FormatCurrency(r["total_cost"]);
                litModalName.Text = DbHelper.SafeHtml(r["name"]);
                litModalAadhar.Text = DbHelper.SafeHtml(r["adhar"]);
                litModalPhone.Text = DbHelper.SafeHtml(r["cont"]);
                litModalEmail.Text = DbHelper.SafeHtml(r["email"]);
                litModalAddress.Text = DbHelper.SafeHtml(r["addr"]);
                litModalTour.Text = DbHelper.SafeHtml(r["tour"]);
                litModalDuration.Text = DbHelper.SafeHtml(r["duration"]);
                litModalLiving.Text = DbHelper.SafeHtml(r["living"]);
                litModalGoing.Text = DbHelper.SafeHtml(r["going"]);
                litModalPay.Text = DbHelper.SafeHtml(r["payment_mode"]);
                litModalMembers.Text = r["member"].ToString() + " (Adults: " + r["adult"] + ", Children: " + r["child"] + ")";
                litModalCoupon.Text = r["coupon_code"] != DBNull.Value && !string.IsNullOrEmpty(r["coupon_code"].ToString())
                    ? r["coupon_code"].ToString() + " (-" + DbHelper.FormatCurrency(r["discount_amount"]) + ")" : "None";
                pnlInvoiceModal.Visible = true;
            }
        }
        else if (e.CommandName == "SetStatus")
        {
            string[] parts = e.CommandArgument.ToString().Split('|');
            int id = Convert.ToInt32(parts[0]);
            string st = parts[1];
            DbHelper.ExecuteNonQuery("UPDATE booking SET status=@s WHERE id=@id",
                new SqlParameter("@s", st), new SqlParameter("@id", id));
            ShowAlert("Booking #BK-" + id + " marked as <b>" + st + "</b>.", true);
            LoadBookings();
        }
        else if (e.CommandName == "DeleteBooking")
        {
            int id = Convert.ToInt32(e.CommandArgument);
            DbHelper.ExecuteNonQuery("DELETE FROM booking WHERE id=@id", new SqlParameter("@id", id));
            ShowAlert("Booking #BK-" + id + " deleted.", true);
            LoadBookings();
        }
    }

    protected void btnCloseModal_Click(object sender, EventArgs e) { pnlInvoiceModal.Visible = false; }

    private void ShowAlert(string msg, bool ok)
    {
        lblMsg.Text = "<div class='admin-alert " + (ok ? "admin-alert-success" : "admin-alert-danger") + "'>" + msg + "</div>";
        lblMsg.Visible = true;
    }
}
