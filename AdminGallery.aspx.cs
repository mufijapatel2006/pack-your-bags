using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AdminGallery : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadGallery();
    }

    private void LoadGallery()
    {
        rptGallery.DataSource = DbHelper.ExecuteQuery("SELECT * FROM galary ORDER BY gi DESC");
        rptGallery.DataBind();
    }

    protected void btnUpload_Click(object sender, EventArgs e)
    {
        try
        {
            string img = txtImageUrl.Text.Trim();
            if (fuImage.HasFile)
            {
                string ext = Path.GetExtension(fuImage.FileName).ToLower();
                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".webp")
                {
                    string fn = "gal_" + DateTime.Now.Ticks + ext;
                    string dir = Server.MapPath("~/images");
                    if (!Directory.Exists(dir)) Directory.CreateDirectory(dir);
                    fuImage.SaveAs(Path.Combine(dir, fn));
                    img = "~/images/" + fn;
                }
                else
                {
                    ShowAlert("Invalid file format. Upload .jpg, .jpeg, .png, or .webp.", false);
                    return;
                }
            }
            if (string.IsNullOrEmpty(img))
            {
                ShowAlert("Please upload a photo file or paste an image URL.", false);
                return;
            }

            DbHelper.ExecuteNonQuery("INSERT INTO galary (gn, gd, img, category) VALUES (@gn, @gd, @img, @cat)",
                new SqlParameter("@gn", txtTitle.Text.Trim()),
                new SqlParameter("@gd", txtDesc.Text.Trim()),
                new SqlParameter("@img", img),
                new SqlParameter("@cat", ddlCategory.SelectedValue));

            txtTitle.Text = ""; txtDesc.Text = ""; txtImageUrl.Text = "";
            ShowAlert("Photo added to gallery successfully!", true);
            LoadGallery();
        }
        catch (Exception ex)
        {
            ShowAlert("Error: " + DbHelper.SafeHtml(ex.Message), false);
        }
    }

    protected void rptGallery_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "DeletePhoto")
        {
            DbHelper.ExecuteNonQuery("DELETE FROM galary WHERE gi=@gi", new SqlParameter("@gi", Convert.ToInt32(e.CommandArgument)));
            ShowAlert("Photo deleted.", true);
            LoadGallery();
        }
    }

    private void ShowAlert(string msg, bool ok)
    {
        lblMsg.Text = "<div class='admin-alert " + (ok ? "admin-alert-success" : "admin-alert-danger") + "'>" + msg + "</div>";
        lblMsg.Visible = true;
    }
}
