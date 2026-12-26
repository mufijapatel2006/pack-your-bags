using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AdminTours : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            pnlForm.Visible = false;
            LoadTours();
        }
    }

    private void LoadTours()
    {
        try
        {
            string search = txtSearch.Text.Trim();
            string query = "SELECT * FROM service WHERE 1=1";
            if (!string.IsNullOrEmpty(search))
            {
                query += " AND (sn LIKE @search OR dept LIKE @search OR ISNULL(category,'') LIKE @search)";
            }
            query += " ORDER BY si DESC";
            gvPackages.DataSource = DbHelper.ExecuteQuery(query, new SqlParameter("@search", "%" + search + "%"));
            gvPackages.DataBind();
        }
        catch (Exception ex)
        {
            ShowAlert("Error loading tours: " + DbHelper.SafeHtml(ex.Message), false);
        }
    }

    protected void btnSearch_Click(object sender, EventArgs e) { LoadTours(); }

    protected void btnShowAdd_Click(object sender, EventArgs e)
    {
        ClearForm();
        litFormTitle.Text = "Add New Tour Package";
        pnlForm.Visible = true;
    }

    protected void btnCancelForm_Click(object sender, EventArgs e) { ClearForm(); pnlForm.Visible = false; }
    protected void btnReset_Click(object sender, EventArgs e) { ClearForm(); }

    private void ClearForm()
    {
        hfServiceId.Value = "0";
        hfExistingImg.Value = "";
        txtSn.Text = "";
        txtDept.Text = "";
        txtCost.Text = "";
        txtDiscount.Text = "0";
        txtDuration.Text = "5 Days / 4 Nights";
        txtFdate.Text = "";
        txtTdate.Text = "";
        txtRating.Text = "4.8";
        txtSeats.Text = "30";
        txtImageUrl.Text = "";
        txtInclusions.Text = "Hotel Stay,Daily Breakfast,Sightseeing Cab,Tour Guide";
        txtSd.Text = "";
        txtItinerary.Text = "";
        chkFeatured.Checked = true;
        pnlPreview.Visible = false;
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        try
        {
            int serviceId = 0;
            int.TryParse(hfServiceId.Value, out serviceId);
            string imagePath = hfExistingImg.Value;

            if (fuImage.HasFile)
            {
                string ext = Path.GetExtension(fuImage.FileName).ToLower();
                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".webp")
                {
                    string safeName = "tour_" + DateTime.Now.Ticks + ext;
                    string folder = Server.MapPath("~/images");
                    if (!Directory.Exists(folder)) Directory.CreateDirectory(folder);
                    fuImage.SaveAs(Path.Combine(folder, safeName));
                    imagePath = "~/images/" + safeName;
                }
                else
                {
                    ShowAlert("Please upload a valid image (.jpg, .jpeg, .png, .webp).", false);
                    return;
                }
            }
            else if (!string.IsNullOrWhiteSpace(txtImageUrl.Text))
            {
                imagePath = txtImageUrl.Text.Trim();
            }

            if (string.IsNullOrEmpty(imagePath))
            {
                imagePath = "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=900&q=80";
            }

            int discount = 0, seats = 30;
            decimal rating = 4.8m;
            int.TryParse(txtDiscount.Text, out discount);
            int.TryParse(txtSeats.Text, out seats);
            decimal.TryParse(txtRating.Text, out rating);
            if (rating < 1) rating = 4.5m;
            if (rating > 5) rating = 5.0m;

            string cleanCost = txtCost.Text.Trim().Replace("₹", "").Replace(",", "").Trim();

            SqlParameter[] prms = new SqlParameter[]
            {
                new SqlParameter("@si", serviceId),
                new SqlParameter("@sn", txtSn.Text.Trim()),
                new SqlParameter("@sd", txtSd.Text.Trim()),
                new SqlParameter("@img", imagePath),
                new SqlParameter("@cost", cleanCost),
                new SqlParameter("@fdate", txtFdate.Text.Trim()),
                new SqlParameter("@tdate", txtTdate.Text.Trim()),
                new SqlParameter("@dept", txtDept.Text.Trim()),
                new SqlParameter("@cat", ddlCategory.SelectedValue),
                new SqlParameter("@dur", txtDuration.Text.Trim()),
                new SqlParameter("@season", ddlSeason.SelectedValue),
                new SqlParameter("@disc", discount),
                new SqlParameter("@rating", rating),
                new SqlParameter("@seats", seats),
                new SqlParameter("@feat", chkFeatured.Checked),
                new SqlParameter("@inc", txtInclusions.Text.Trim()),
                new SqlParameter("@itin", txtItinerary.Text.Trim())
            };

            if (serviceId == 0)
            {
                string sql = @"INSERT INTO service (sn, sd, img, cost, fdate, tdate, dept, category, duration_text, season, discount_percent, rating, max_seats, is_featured, inclusions, itinerary)
                               VALUES (@sn, @sd, @img, @cost, @fdate, @tdate, @dept, @cat, @dur, @season, @disc, @rating, @seats, @feat, @inc, @itin)";
                DbHelper.ExecuteNonQuery(sql, prms);
                ShowAlert("Tour package '<b>" + DbHelper.SafeHtml(txtSn.Text.Trim()) + "</b>' added live!", true);
            }
            else
            {
                string sql = @"UPDATE service SET sn=@sn, sd=@sd, img=@img, cost=@cost, fdate=@fdate, tdate=@tdate, dept=@dept,
                               category=@cat, duration_text=@dur, season=@season, discount_percent=@disc, rating=@rating, max_seats=@seats,
                               is_featured=@feat, inclusions=@inc, itinerary=@itin WHERE si=@si";
                DbHelper.ExecuteNonQuery(sql, prms);
                ShowAlert("Tour package '<b>" + DbHelper.SafeHtml(txtSn.Text.Trim()) + "</b>' updated!", true);
            }

            ClearForm();
            pnlForm.Visible = false;
            LoadTours();
        }
        catch (Exception ex)
        {
            ShowAlert("Error saving tour: " + DbHelper.SafeHtml(ex.Message), false);
        }
    }

    protected void gvPackages_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "EditTour")
        {
            int id = Convert.ToInt32(e.CommandArgument);
            DataTable dt = DbHelper.ExecuteQuery("SELECT * FROM service WHERE si = @si", new SqlParameter("@si", id));
            if (dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                hfServiceId.Value = id.ToString();
                txtSn.Text = r["sn"].ToString();
                txtDept.Text = r["dept"].ToString();
                txtCost.Text = r["cost"].ToString();
                txtFdate.Text = r["fdate"].ToString().Trim();
                txtTdate.Text = r["tdate"].ToString().Trim();
                txtSd.Text = r["sd"].ToString();
                txtDuration.Text = r["duration_text"] != DBNull.Value ? r["duration_text"].ToString() : "";
                txtDiscount.Text = r["discount_percent"] != DBNull.Value ? r["discount_percent"].ToString() : "0";
                txtRating.Text = r["rating"] != DBNull.Value ? r["rating"].ToString() : "4.8";
                txtSeats.Text = r["max_seats"] != DBNull.Value ? r["max_seats"].ToString() : "30";
                txtInclusions.Text = r["inclusions"] != DBNull.Value ? r["inclusions"].ToString() : "";
                txtItinerary.Text = r["itinerary"] != DBNull.Value ? r["itinerary"].ToString().Replace("|", "\n") : "";
                chkFeatured.Checked = r["is_featured"] != DBNull.Value && Convert.ToBoolean(r["is_featured"]);

                string cat = r["category"] != DBNull.Value ? r["category"].ToString() : "";
                if (ddlCategory.Items.FindByValue(cat) != null) ddlCategory.SelectedValue = cat;
                string sea = r["season"] != DBNull.Value ? r["season"].ToString() : "";
                if (ddlSeason.Items.FindByValue(sea) != null) ddlSeason.SelectedValue = sea;

                string img = r["img"].ToString();
                hfExistingImg.Value = img;
                txtImageUrl.Text = img.StartsWith("http", StringComparison.OrdinalIgnoreCase) ? img : "";
                if (!string.IsNullOrEmpty(img))
                {
                    imgCurrent.Src = DbHelper.ResolveImageUrl(img);
                    pnlPreview.Visible = true;
                }
                else pnlPreview.Visible = false;

                litFormTitle.Text = "Edit Tour Package: " + r["sn"].ToString();
                pnlForm.Visible = true;
            }
        }
        else if (e.CommandName == "DeleteTour")
        {
            int id = Convert.ToInt32(e.CommandArgument);
            try
            {
                DbHelper.ExecuteNonQuery("DELETE FROM service WHERE si = @si", new SqlParameter("@si", id));
                ShowAlert("Tour package deleted.", true);
                LoadTours();
            }
            catch (Exception ex)
            {
                ShowAlert("Error deleting tour: " + DbHelper.SafeHtml(ex.Message), false);
            }
        }
    }

    private void ShowAlert(string message, bool isSuccess)
    {
        lblMsg.Text = string.Format("<div class='admin-alert {0}'><i class='fa-solid {1}'></i> {2}</div>",
            isSuccess ? "admin-alert-success" : "admin-alert-danger",
            isSuccess ? "fa-circle-check" : "fa-triangle-exclamation",
            message);
        lblMsg.Visible = true;
    }
}
