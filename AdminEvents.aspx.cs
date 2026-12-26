using System;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AdminEvents : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadEvents();
    }

    private void LoadEvents()
    {
        gvEvents.DataSource = DbHelper.ExecuteQuery("SELECT * FROM event ORDER BY ei DESC");
        gvEvents.DataBind();
    }

    protected void btnAdd_Click(object sender, EventArgs e)
    {
        try
        {
            string img = txtImageUrl.Text.Trim();
            if (fuImage.HasFile)
            {
                string ext = Path.GetExtension(fuImage.FileName).ToLower();
                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".webp")
                {
                    string fn = "evt_" + DateTime.Now.Ticks + ext;
                    string dir = Server.MapPath("~/images");
                    if (!Directory.Exists(dir)) Directory.CreateDirectory(dir);
                    fuImage.SaveAs(Path.Combine(dir, fn));
                    img = "~/images/" + fn;
                }
            }
            if (string.IsNullOrEmpty(img))
                img = "https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=800&q=80";

            DbHelper.ExecuteNonQuery(@"INSERT INTO event (en, ed, img, event_date, location, category, price)
                VALUES (@en,@ed,@img,@dt,@loc,@cat,@price)",
                new SqlParameter("@en", txtTitle.Text.Trim()),
                new SqlParameter("@ed", txtDesc.Text.Trim()),
                new SqlParameter("@img", img),
                new SqlParameter("@dt", txtDates.Text.Trim()),
                new SqlParameter("@loc", txtLocation.Text.Trim()),
                new SqlParameter("@cat", ddlCategory.SelectedValue),
                new SqlParameter("@price", txtPrice.Text.Trim().Replace("₹","").Replace(",","")));

            txtTitle.Text = ""; txtDates.Text = ""; txtLocation.Text = ""; txtPrice.Text = ""; txtImageUrl.Text = ""; txtDesc.Text = "";
            ShowAlert("Event published live on homepage!", true);
            LoadEvents();
        }
        catch (Exception ex)
        {
            ShowAlert("Error: " + DbHelper.SafeHtml(ex.Message), false);
        }
    }

    protected void gvEvents_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "DeleteEvt")
        {
            DbHelper.ExecuteNonQuery("DELETE FROM event WHERE ei=@id", new SqlParameter("@id", Convert.ToInt32(e.CommandArgument)));
            ShowAlert("Event deleted.", true);
            LoadEvents();
        }
    }

    private void ShowAlert(string msg, bool ok)
    {
        lblMsg.Text = "<div class='admin-alert " + (ok ? "admin-alert-success" : "admin-alert-danger") + "'>" + msg + "</div>";
        lblMsg.Visible = true;
    }
}
