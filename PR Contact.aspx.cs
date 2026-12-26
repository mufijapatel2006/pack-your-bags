using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class PR_Contact : System.Web.UI.Page
{
    public string Address = "Pack your Bags Tower, Sangli / Mumbai, Maharashtra";
    public string Phone1 = "+91 90677 86124";
    public string Phone2 = "+91 99754 04294";
    public string Email1 = "info@voyagetravels.com";
    public string Email2 = "support@voyagetravels.com";
    public string WorkingHours = "Mon - Sat: 9:00 AM - 8:00 PM";

    protected void Page_Load(object sender, EventArgs e)
    {
        Address = DbHelper.GetSetting("address", Address);
        Phone1 = DbHelper.GetSetting("phone1", Phone1);
        Phone2 = DbHelper.GetSetting("phone2", Phone2);
        Email1 = DbHelper.GetSetting("email1", Email1);
        Email2 = DbHelper.GetSetting("email2", Email2);
        WorkingHours = DbHelper.GetSetting("working_hours", WorkingHours);

        if (!IsPostBack)
        {
            if (Request.QueryString["topic"] != null)
            {
                TextBox5.Text = Request.QueryString["topic"];
            }
            LoadFaqs();
        }
    }

    private void LoadFaqs()
    {
        try
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT * FROM faqs ORDER BY ISNULL(display_order,1) ASC, id ASC");
            rptFaqs.DataSource = dt;
            rptFaqs.DataBind();
        }
        catch { }
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        try
        {
            string query = @"INSERT INTO contact (fn, ln, phone, email, cont, sub, created_date)
                             VALUES (@fn, @ln, @phone, @email, @cont, @sub, GETDATE())";

            SqlParameter[] prms = new SqlParameter[]
            {
                new SqlParameter("@fn", TextBox1.Text.Trim()),
                new SqlParameter("@ln", TextBox2.Text.Trim()),
                new SqlParameter("@phone", TextBox3.Text.Trim()),
                new SqlParameter("@email", TextBox4.Text.Trim()),
                new SqlParameter("@cont", TextBox5.Text.Trim()),
                new SqlParameter("@sub", TextBox6.Text.Trim())
            };

            DbHelper.ExecuteNonQuery(query, prms);

            lblMsg.Text = "<div class='admin-alert admin-alert-success'><i class='fa-solid fa-check-circle'></i> Thank you! Your travel inquiry has been received. Our team will contact you shortly.</div>";
            lblMsg.Visible = true;

            TextBox1.Text = "";
            TextBox2.Text = "";
            TextBox3.Text = "";
            TextBox4.Text = "";
            TextBox5.Text = "";
            TextBox6.Text = "";
        }
        catch (Exception ex)
        {
            lblMsg.Text = "<div class='admin-alert admin-alert-danger'><i class='fa-solid fa-triangle-exclamation'></i> Error submitting inquiry: " + DbHelper.SafeHtml(ex.Message) + "</div>";
            lblMsg.Visible = true;
        }
    }
}
