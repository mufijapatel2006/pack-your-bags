using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString["msg"] == "loggedout")
            {
                Label3.Text = "<div class='login-alert login-alert-success'><i class='fa fa-check-circle'></i> You have been logged out successfully.</div>";
                Label3.Visible = true;
            }
        }
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        try
        {
            string username = TextBox1.Text.Trim();
            string pass = TextBox2.Text.Trim();

            string query = "SELECT * FROM admin WHERE username=@username AND pass=@pass";
            SqlParameter[] prms = new SqlParameter[]
            {
                new SqlParameter("@username", username),
                new SqlParameter("@pass", pass)
            };

            DataTable dt = DbHelper.ExecuteQuery(query, prms);

            if (dt.Rows.Count > 0)
            {
                Session["admin"] = username;
                Response.Redirect("AdminDashboard.aspx");
            }
            else
            {
                Label3.Text = "<div class='login-alert login-alert-danger'><i class='fa fa-exclamation-circle'></i> Invalid username or password. Please try again.</div>";
                Label3.Visible = true;
            }
        }
        catch (Exception ex)
        {
            Label3.Text = "<div class='login-alert login-alert-danger'><i class='fa fa-exclamation-triangle'></i> Database error: " + ex.Message + "</div>";
            Label3.Visible = true;
        }
    }
}