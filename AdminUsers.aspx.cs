using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AdminUsers : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadAdmins();
        }
    }

    private void LoadAdmins()
    {
        try
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT id, username FROM admin ORDER BY id ASC");
            gvAdmins.DataSource = dt;
            gvAdmins.DataBind();
        }
        catch (Exception ex)
        {
            ShowAlert("Error loading admins: " + ex.Message, false);
        }
    }

    protected void btnCreateAdmin_Click(object sender, EventArgs e)
    {
        try
        {
            string username = txtNewUsername.Text.Trim();
            string pass = txtNewPass.Text.Trim();

            // Check if already exists
            DataTable dtCheck = DbHelper.ExecuteQuery("SELECT * FROM admin WHERE username = @username", new SqlParameter("@username", username));
            if (dtCheck.Rows.Count > 0)
            {
                ShowAlert("An admin with username '<b>" + username + "</b>' already exists.", false);
                return;
            }

            string query = "INSERT INTO admin (username, pass) VALUES (@username, @pass)";
            DbHelper.ExecuteNonQuery(query,
                new SqlParameter("@username", username),
                new SqlParameter("@pass", pass));

            ShowAlert("Admin user '<b>" + username + "</b>' created successfully!", true);
            txtNewUsername.Text = "";
            txtNewPass.Text = "";
            txtConfirmPass.Text = "";
            LoadAdmins();
        }
        catch (Exception ex)
        {
            ShowAlert("Error creating admin: " + ex.Message, false);
        }
    }

    protected void gvAdmins_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "DeleteAdmin")
        {
            int id = Convert.ToInt32(e.CommandArgument);
            try
            {
                DbHelper.ExecuteNonQuery("DELETE FROM admin WHERE id = @id", new SqlParameter("@id", id));
                ShowAlert("Admin user removed successfully.", true);
                LoadAdmins();
            }
            catch (Exception ex)
            {
                ShowAlert("Error deleting admin: " + ex.Message, false);
            }
        }
    }

    private void ShowAlert(string message, bool isSuccess)
    {
        lblMsg.Text = string.Format("<div class='admin-alert {0}'><i class='fa {1}'></i> {2}</div>",
            isSuccess ? "admin-alert-success" : "admin-alert-danger",
            isSuccess ? "fa-check-circle" : "fa-exclamation-triangle",
            message);
        lblMsg.Visible = true;
    }
}
