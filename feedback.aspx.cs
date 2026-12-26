using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class feedback : System.Web.UI.Page
{
    public string AvgRating = "5.0";
    public int TotalReviews = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadFeedbackList();
        }
    }

    private void LoadFeedbackList()
    {
        try
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT TOP 8 * FROM feedback WHERE Suggestion IS NOT NULL AND LTRIM(RTRIM(Suggestion)) <> '' ORDER BY id DESC");
            rptReviews.DataSource = dt;
            rptReviews.DataBind();

            object cnt = DbHelper.ExecuteScalar("SELECT COUNT(*) FROM feedback WHERE Suggestion IS NOT NULL AND LTRIM(RTRIM(Suggestion)) <> ''");
            if (cnt != null && cnt != DBNull.Value) TotalReviews = Convert.ToInt32(cnt);

            object avg = DbHelper.ExecuteScalar("SELECT AVG(CAST(ISNULL(rating,5) AS FLOAT)) FROM feedback WHERE Suggestion IS NOT NULL AND LTRIM(RTRIM(Suggestion)) <> ''");
            if (avg != null && avg != DBNull.Value) AvgRating = Convert.ToDouble(avg).ToString("0.0");
        }
        catch { }
    }

    protected void btnSubmitFeedback_Click(object sender, EventArgs e)
    {
        try
        {
            int rating = 5;
            int.TryParse(ddlRating.SelectedValue, out rating);

            string query = @"INSERT INTO feedback (name, email, phone, stastify, Suggestion, rating, created_date)
                             VALUES (@name, @email, @phone, @stastify, @Suggestion, @rating, GETDATE())";

            SqlParameter[] prms = new SqlParameter[]
            {
                new SqlParameter("@name", txtName.Text.Trim()),
                new SqlParameter("@email", txtEmail.Text.Trim()),
                new SqlParameter("@phone", txtPhone.Text.Trim()),
                new SqlParameter("@stastify", ddlSatisfy.SelectedValue),
                new SqlParameter("@Suggestion", txtSuggestion.Text.Trim()),
                new SqlParameter("@rating", rating)
            };

            DbHelper.ExecuteNonQuery(query, prms);

            lblMsg.Text = "<div class='admin-alert admin-alert-success'><i class='fa-solid fa-check-circle'></i> Thank you for your review! It is now live on our site.</div>";
            lblMsg.Visible = true;

            txtName.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
            txtSuggestion.Text = "";

            LoadFeedbackList();
        }
        catch (Exception ex)
        {
            lblMsg.Text = "<div class='admin-alert admin-alert-danger'><i class='fa-solid fa-triangle-exclamation'></i> Error submitting feedback: " + DbHelper.SafeHtml(ex.Message) + "</div>";
            lblMsg.Visible = true;
        }
    }
}
