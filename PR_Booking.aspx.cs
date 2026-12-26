using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class PR_Booking : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadTourPackages();
            if (Request.QueryString["tour"] != null)
            {
                string tourParam = Request.QueryString["tour"].Trim();
                foreach (ListItem item in ddlTour.Items)
                {
                    if (item.Text.Equals(tourParam, StringComparison.OrdinalIgnoreCase) ||
                        item.Text.IndexOf(tourParam, StringComparison.OrdinalIgnoreCase) >= 0)
                    {
                        ddlTour.ClearSelection();
                        item.Selected = true;
                        break;
                    }
                }
            }
            OnTourSelected();
        }
    }

    private void LoadTourPackages()
    {
        try
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT si, sn, cost, ISNULL(discount_percent,0) AS discount_percent FROM service ORDER BY sn ASC");
            ddlTour.Items.Clear();
            ddlTour.Items.Add(new ListItem("-- Select a Tour Destination --", ""));
            foreach (DataRow row in dt.Rows)
            {
                string name = row["sn"].ToString();
                decimal baseCost = DbHelper.ParseMoney(row["cost"]);
                int pct = Convert.ToInt32(row["discount_percent"]);
                decimal effCost = pct > 0 && pct < 90 ? Math.Round(baseCost * (100 - pct) / 100m) : baseCost;
                ddlTour.Items.Add(new ListItem(name, effCost.ToString("0")));
            }
        }
        catch (Exception ex)
        {
            lblMsg.Text = "Error loading tour destinations: " + DbHelper.SafeHtml(ex.Message);
            lblMsg.Visible = true;
        }
    }

    protected void ddlTour_SelectedIndexChanged(object sender, EventArgs e)
    {
        OnTourSelected();
    }

    private void OnTourSelected()
    {
        if (!string.IsNullOrEmpty(ddlTour.SelectedValue))
        {
            string selectedTour = ddlTour.SelectedItem.Text;
            string selectedCost = ddlTour.SelectedValue;
            txtTourCost.Text = DbHelper.FormatCurrency(selectedCost);
            txtGoing.Text = selectedTour;
            lblSummaryTour.Text = selectedTour;
            lblSummaryRate.Text = DbHelper.FormatCurrency(selectedCost);

            try
            {
                DataTable dt = DbHelper.ExecuteQuery("SELECT TOP 1 dept, duration_text, fdate, tdate FROM service WHERE sn = @sn",
                    new SqlParameter("@sn", selectedTour));
                if (dt.Rows.Count > 0)
                {
                    if (string.IsNullOrEmpty(txtLiving.Text)) txtLiving.Text = dt.Rows[0]["dept"].ToString();
                    string dur = dt.Rows[0]["duration_text"] != DBNull.Value ? dt.Rows[0]["duration_text"].ToString() : "";
                    string fdate = dt.Rows[0]["fdate"].ToString().Trim();
                    string tdate = dt.Rows[0]["tdate"].ToString().Trim();
                    txtDuration.Text = !string.IsNullOrEmpty(dur) ? dur : (fdate + " to " + tdate);
                }
            }
            catch { }
        }
        else
        {
            txtTourCost.Text = "₹ 0";
            lblSummaryTour.Text = "None Selected";
            lblSummaryRate.Text = "₹ 0";
        }
        UpdateCalculation();
    }

    protected void CalculateTotal_TextChanged(object sender, EventArgs e)
    {
        UpdateCalculation();
    }

    protected void btnApplyCoupon_Click(object sender, EventArgs e)
    {
        string code = txtCoupon.Text.Trim().ToUpper();
        hfAppliedCoupon.Value = "";
        hfCouponPct.Value = "0";
        hfCouponMax.Value = "0";
        lblCouponMsg.Visible = true;

        if (string.IsNullOrEmpty(code))
        {
            lblCouponMsg.Text = "<span style='color:#dc2626;'>Enter a promo code first.</span>";
            UpdateCalculation();
            return;
        }

        try
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT * FROM coupons WHERE UPPER(code) = @c AND ISNULL(is_active,1)=1",
                new SqlParameter("@c", code));
            if (dt.Rows.Count > 0)
            {
                int pct = Convert.ToInt32(dt.Rows[0]["discount_percent"]);
                int maxDisc = dt.Rows[0]["max_discount"] != DBNull.Value ? Convert.ToInt32(dt.Rows[0]["max_discount"]) : 10000;
                hfAppliedCoupon.Value = code;
                hfCouponPct.Value = pct.ToString();
                hfCouponMax.Value = maxDisc.ToString();
                lblCouponMsg.Text = "<span style='color:#059669; font-weight:700;'><i class='fa-solid fa-circle-check'></i> " + code + " applied (" + pct + "% OFF, max ₹" + maxDisc.ToString("N0") + ")!</span>";
            }
            else
            {
                lblCouponMsg.Text = "<span style='color:#dc2626;'><i class='fa-solid fa-circle-xmark'></i> Invalid or inactive promo code.</span>";
            }
        }
        catch
        {
            lblCouponMsg.Text = "<span style='color:#dc2626;'>Unable to verify coupon right now.</span>";
        }
        UpdateCalculation();
    }

    private decimal ComputeFare(out int adults, out int children, out int totalMembers, out decimal subtotal, out decimal discount)
    {
        adults = 1;
        children = 0;
        int.TryParse(txtAdults.Text, out adults);
        if (adults < 1) adults = 1;
        int.TryParse(txtChildren.Text, out children);
        if (children < 0) children = 0;
        totalMembers = adults + children;

        decimal rate = DbHelper.ParseMoney(ddlTour.SelectedValue);
        subtotal = (adults * rate) + (children * (rate * 0.5m));
        discount = 0m;

        int pct = 0;
        int maxDisc = 0;
        int.TryParse(hfCouponPct.Value, out pct);
        int.TryParse(hfCouponMax.Value, out maxDisc);
        if (pct > 0 && subtotal > 0)
        {
            discount = Math.Round(subtotal * pct / 100m);
            if (maxDisc > 0 && discount > maxDisc) discount = maxDisc;
        }

        return Math.Max(0m, subtotal - discount);
    }

    private void UpdateCalculation()
    {
        int adults, children, total;
        decimal subtotal, discount;
        decimal finalTotal = ComputeFare(out adults, out children, out total, out subtotal, out discount);

        txtTotalMembers.Text = total.ToString();
        lblSummaryAdults.Text = adults.ToString();
        lblSummaryChildren.Text = children.ToString();
        lblSummarySubtotal.Text = DbHelper.FormatCurrency(subtotal);
        lblSummaryTotal.Text = DbHelper.FormatCurrency(finalTotal);

        if (discount > 0 && !string.IsNullOrEmpty(hfAppliedCoupon.Value))
        {
            rowDiscount.Visible = true;
            lblDiscountCode.Text = hfAppliedCoupon.Value;
            lblSummaryDiscount.Text = DbHelper.FormatCurrency(discount);
        }
        else
        {
            rowDiscount.Visible = false;
        }
    }

    protected void btnSubmitBooking_Click(object sender, EventArgs e)
    {
        try
        {
            if (string.IsNullOrEmpty(ddlTour.SelectedValue))
            {
                lblMsg.Text = "Please select a valid tour package from the dropdown.";
                lblMsg.Visible = true;
                return;
            }

            int adults, children, total;
            decimal subtotal, discount;
            decimal totalAmount = ComputeFare(out adults, out children, out total, out subtotal, out discount);
            int senior = 0;
            int.TryParse(txtSenior.Text, out senior);

            string query = @"
                INSERT INTO booking (name, addr, cont, email, tour, living, going, duration, child, adult, member, adhar, below, above, status, total_cost, booking_date, coupon_code, discount_amount, payment_mode)
                VALUES (@name, @addr, @cont, @email, @tour, @living, @going, @duration, @child, @adult, @member, @adhar, @below, @above, 'Confirmed', @total_cost, GETDATE(), @coupon, @discount, @paymode);
                SELECT SCOPE_IDENTITY();";

            SqlParameter[] prms = new SqlParameter[]
            {
                new SqlParameter("@name", txtName.Text.Trim()),
                new SqlParameter("@addr", txtAddress.Text.Trim()),
                new SqlParameter("@cont", txtContact.Text.Trim()),
                new SqlParameter("@email", txtEmail.Text.Trim()),
                new SqlParameter("@tour", ddlTour.SelectedItem.Text),
                new SqlParameter("@living", txtLiving.Text.Trim()),
                new SqlParameter("@going", txtGoing.Text.Trim()),
                new SqlParameter("@duration", txtDuration.Text.Trim()),
                new SqlParameter("@child", children),
                new SqlParameter("@adult", adults),
                new SqlParameter("@member", total),
                new SqlParameter("@adhar", txtAdhar.Text.Trim()),
                new SqlParameter("@below", children.ToString()),
                new SqlParameter("@above", senior.ToString()),
                new SqlParameter("@total_cost", totalAmount.ToString("0")),
                new SqlParameter("@coupon", string.IsNullOrEmpty(hfAppliedCoupon.Value) ? (object)DBNull.Value : hfAppliedCoupon.Value),
                new SqlParameter("@discount", discount.ToString("0")),
                new SqlParameter("@paymode", ddlPaymentMode.SelectedValue)
            };

            object newIdObj = DbHelper.ExecuteScalar(query, prms);
            int newId = newIdObj != null && newIdObj != DBNull.Value ? Convert.ToInt32(newIdObj) : 1001;

            litRefId.Text = "VOYAGE-" + DateTime.Now.Year + "-" + newId.ToString("D4");
            litConfirmedCost.Text = DbHelper.FormatCurrency(totalAmount);
            litPaymentMode.Text = ddlPaymentMode.SelectedValue;
            litLeadName.Text = DbHelper.SafeHtml(txtName.Text.Trim());
            litTourName.Text = DbHelper.SafeHtml(ddlTour.SelectedItem.Text);
            litPhone.Text = DbHelper.SafeHtml(txtContact.Text.Trim());
            litEmail.Text = DbHelper.SafeHtml(txtEmail.Text.Trim());
            litFrom.Text = DbHelper.SafeHtml(txtLiving.Text.Trim());
            litTo.Text = DbHelper.SafeHtml(txtGoing.Text.Trim());
            litDuration.Text = DbHelper.SafeHtml(txtDuration.Text.Trim());
            litMembers.Text = total + " Person(s)";
            litAdults.Text = adults.ToString();
            litChildren.Text = children.ToString();
            litAadhar.Text = DbHelper.SafeHtml(txtAdhar.Text.Trim());

            if (discount > 0 && !string.IsNullOrEmpty(hfAppliedCoupon.Value))
            {
                litVoucherDiscount.Text = hfAppliedCoupon.Value + " — Saved " + DbHelper.FormatCurrency(discount);
                pnlCouponVoucher.Visible = true;
            }

            pnlBookingForm.Visible = false;
            pnlConfirmation.Visible = true;
        }
        catch (Exception ex)
        {
            lblMsg.Text = "An error occurred while processing your booking: " + DbHelper.SafeHtml(ex.Message);
            lblMsg.Visible = true;
        }
    }

    protected void btnBookAnother_Click(object sender, EventArgs e)
    {
        Response.Redirect("PR_Booking.aspx");
    }
}
