using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AdminCoupons : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadCoupons();
    }

    private void LoadCoupons()
    {
        gvCoupons.DataSource = DbHelper.ExecuteQuery("SELECT * FROM coupons ORDER BY id DESC");
        gvCoupons.DataBind();
    }

    protected void btnAdd_Click(object sender, EventArgs e)
    {
        try
        {
            string code = txtCode.Text.Trim().ToUpper();
            int pct = 10, maxD = 5000;
            int.TryParse(txtPct.Text, out pct);
            int.TryParse(txtMax.Text, out maxD);
            if (pct < 1) pct = 1;
            if (pct > 90) pct = 90;

            DbHelper.ExecuteNonQuery(@"INSERT INTO coupons (code, discount_percent, max_discount, description, is_active, expiry_date)
                VALUES (@c,@p,@m,@d,1,@e)",
                new SqlParameter("@c", code),
                new SqlParameter("@p", pct),
                new SqlParameter("@m", maxD),
                new SqlParameter("@d", txtDesc.Text.Trim()),
                new SqlParameter("@e", txtExpiry.Text.Trim()));

            txtCode.Text = ""; txtDesc.Text = ""; txtExpiry.Text = "";
            ShowAlert("Promo code <b>" + DbHelper.SafeHtml(code) + "</b> is now live!", true);
            LoadCoupons();
        }
        catch (Exception ex)
        {
            ShowAlert("Error creating coupon: " + DbHelper.SafeHtml(ex.Message), false);
        }
    }

    protected void gvCoupons_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int id = Convert.ToInt32(e.CommandArgument);
        if (e.CommandName == "Toggle")
        {
            DbHelper.ExecuteNonQuery("UPDATE coupons SET is_active = CASE WHEN ISNULL(is_active,1)=1 THEN 0 ELSE 1 END WHERE id=@id",
                new SqlParameter("@id", id));
            ShowAlert("Coupon status updated.", true);
            LoadCoupons();
        }
        else if (e.CommandName == "DeleteCpn")
        {
            DbHelper.ExecuteNonQuery("DELETE FROM coupons WHERE id=@id", new SqlParameter("@id", id));
            ShowAlert("Coupon deleted.", true);
            LoadCoupons();
        }
    }

    private void ShowAlert(string msg, bool ok)
    {
        lblMsg.Text = "<div class='admin-alert " + (ok ? "admin-alert-success" : "admin-alert-danger") + "'>" + msg + "</div>";
        lblMsg.Visible = true;
    }
}
