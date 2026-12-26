using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AdminContacts : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadContacts();
        }
    }

    private void LoadContacts()
    {
        try
        {
            string search = txtSearch.Text.Trim();
            string query = "SELECT * FROM contact WHERE 1=1";
            if (!string.IsNullOrEmpty(search))
            {
                query += " AND (fn LIKE @search OR ln LIKE @search OR email LIKE @search OR phone LIKE @search OR cont LIKE @search OR sub LIKE @search)";
            }
            query += " ORDER BY id DESC";

            SqlParameter[] prms = new SqlParameter[]
            {
                new SqlParameter("@search", "%" + search + "%")
            };

            DataTable dt = DbHelper.ExecuteQuery(query, prms);
            gvContacts.DataSource = dt;
            gvContacts.DataBind();

            litCount.Text = "Total Inquiries: <b>" + dt.Rows.Count + "</b>";
        }
        catch (Exception ex)
        {
            ShowAlert("Error loading inquiries: " + ex.Message, false);
        }
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        LoadContacts();
    }

    protected void btnReset_Click(object sender, EventArgs e)
    {
        txtSearch.Text = "";
        LoadContacts();
    }

    protected void gvContacts_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "DeleteInquiry")
        {
            int id = Convert.ToInt32(e.CommandArgument);
            try
            {
                DbHelper.ExecuteNonQuery("DELETE FROM contact WHERE id = @id", new SqlParameter("@id", id));
                ShowAlert("Inquiry deleted successfully.", true);
                LoadContacts();
            }
            catch (Exception ex)
            {
                ShowAlert("Error deleting inquiry: " + ex.Message, false);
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
