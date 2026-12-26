using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AdminHotels : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadHotels();
    }

    private void LoadHotels()
    {
        gvHotels.DataSource = DbHelper.ExecuteQuery("SELECT * FROM hotels ORDER BY id DESC");
        gvHotels.DataBind();
    }

    protected void btnShowAdd_Click(object sender, EventArgs e)
    {
        hfHotelId.Value = "0";
        hfExistingImg.Value = "";
        txtName.Text = ""; txtLocation.Text = ""; txtPrice.Text = "";
        txtLinkedTour.Text = ""; txtImageUrl.Text = ""; txtAmenities.Text = ""; txtDesc.Text = "";
        litFormTitle.Text = "Add New Hotel / Resort";
        pnlForm.Visible = true;
    }

    protected void btnCancel_Click(object sender, EventArgs e) { pnlForm.Visible = false; }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        try
        {
            int id = 0; int.TryParse(hfHotelId.Value, out id);
            string img = hfExistingImg.Value;
            if (fuImage.HasFile)
            {
                string ext = Path.GetExtension(fuImage.FileName).ToLower();
                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".webp")
                {
                    string fn = "hotel_" + DateTime.Now.Ticks + ext;
                    string dir = Server.MapPath("~/images");
                    if (!Directory.Exists(dir)) Directory.CreateDirectory(dir);
                    fuImage.SaveAs(Path.Combine(dir, fn));
                    img = "~/images/" + fn;
                }
            }
            else if (!string.IsNullOrWhiteSpace(txtImageUrl.Text))
            {
                img = txtImageUrl.Text.Trim();
            }
            if (string.IsNullOrEmpty(img))
                img = "https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=900&q=80";

            SqlParameter[] prms = {
                new SqlParameter("@id", id),
                new SqlParameter("@name", txtName.Text.Trim()),
                new SqlParameter("@loc", txtLocation.Text.Trim()),
                new SqlParameter("@cat", ddlCategory.SelectedValue),
                new SqlParameter("@stars", Convert.ToInt32(ddlStars.SelectedValue)),
                new SqlParameter("@price", txtPrice.Text.Trim().Replace("₹","").Replace(",","")),
                new SqlParameter("@amen", txtAmenities.Text.Trim()),
                new SqlParameter("@desc", txtDesc.Text.Trim()),
                new SqlParameter("@img", img),
                new SqlParameter("@tour", txtLinkedTour.Text.Trim())
            };

            if (id == 0)
            {
                DbHelper.ExecuteNonQuery(@"INSERT INTO hotels (name, location, category, star_rating, price_per_night, amenities, description, image_url, linked_tour, is_featured)
                    VALUES (@name,@loc,@cat,@stars,@price,@amen,@desc,@img,@tour,1)", prms);
                ShowAlert("Hotel added successfully!", true);
            }
            else
            {
                DbHelper.ExecuteNonQuery(@"UPDATE hotels SET name=@name, location=@loc, category=@cat, star_rating=@stars,
                    price_per_night=@price, amenities=@amen, description=@desc, image_url=@img, linked_tour=@tour WHERE id=@id", prms);
                ShowAlert("Hotel updated successfully!", true);
            }
            pnlForm.Visible = false;
            LoadHotels();
        }
        catch (Exception ex)
        {
            ShowAlert("Error: " + DbHelper.SafeHtml(ex.Message), false);
        }
    }

    protected void gvHotels_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int id = Convert.ToInt32(e.CommandArgument);
        if (e.CommandName == "EditHotel")
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT * FROM hotels WHERE id=@id", new SqlParameter("@id", id));
            if (dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                hfHotelId.Value = id.ToString();
                txtName.Text = r["name"].ToString();
                txtLocation.Text = r["location"].ToString();
                if (ddlCategory.Items.FindByValue(r["category"].ToString()) != null) ddlCategory.SelectedValue = r["category"].ToString();
                if (ddlStars.Items.FindByValue(r["star_rating"].ToString()) != null) ddlStars.SelectedValue = r["star_rating"].ToString();
                txtPrice.Text = r["price_per_night"].ToString();
                txtLinkedTour.Text = r["linked_tour"].ToString();
                txtAmenities.Text = r["amenities"].ToString();
                txtDesc.Text = r["description"].ToString();
                hfExistingImg.Value = r["image_url"].ToString();
                txtImageUrl.Text = r["image_url"].ToString().StartsWith("http", StringComparison.OrdinalIgnoreCase) ? r["image_url"].ToString() : "";
                litFormTitle.Text = "Edit Hotel: " + r["name"].ToString();
                pnlForm.Visible = true;
            }
        }
        else if (e.CommandName == "DeleteHotel")
        {
            DbHelper.ExecuteNonQuery("DELETE FROM hotels WHERE id=@id", new SqlParameter("@id", id));
            ShowAlert("Hotel deleted.", true);
            LoadHotels();
        }
    }

    private void ShowAlert(string msg, bool ok)
    {
        lblMsg.Text = "<div class='admin-alert " + (ok ? "admin-alert-success" : "admin-alert-danger") + "'>" + msg + "</div>";
        lblMsg.Visible = true;
    }
}
