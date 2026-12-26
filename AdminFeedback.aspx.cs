using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AdminFeedback : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadFeedback();
        }
    }

    private void LoadFeedback()
    {
        try
        {
            string search = txtSearch.Text.Trim();
            string query = "SELECT * FROM feedback WHERE 1=1";
            if (!string.IsNullOrEmpty(search))
            {
                query += " AND (name LIKE @search OR email LIKE @search OR phone LIKE @search OR Suggestion LIKE @search)";
            }
            query += " ORDER BY id DESC";

            SqlParameter[] prms = new SqlParameter[]
            {
                new SqlParameter("@search", "%" + search + "%")
            };

            DataTable dt = DbHelper.ExecuteQuery(query, prms);
            gvFeedback.DataSource = dt;
            gvFeedback.DataBind();

            litCount.Text = "Total Reviews: <b>" + dt.Rows.Count + "</b>";
        }
        catch (Exception ex)
        {
            ShowAlert("Error loading feedback: " + ex.Message, false);
        }
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        LoadFeedback();
    }

    protected void btnReset_Click(object sender, EventArgs e)
    {
        txtSearch.Text = "";
        LoadFeedback();
    }

    protected void gvFeedback_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "DeleteFeedback")
        {
            int id = Convert.ToInt32(e.CommandArgument);
            try
            {
                DbHelper.ExecuteNonQuery("DELETE FROM feedback WHERE id = @id", new SqlParameter("@id", id));
                ShowAlert("Feedback deleted successfully.", true);
                LoadFeedback();
            }
            catch (Exception ex)
            {
                ShowAlert("Error deleting feedback: " + ex.Message, false);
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
