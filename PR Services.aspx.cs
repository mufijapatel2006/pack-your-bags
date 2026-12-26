using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class PR_Services : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadFilterDropdowns();
            if (Request.QueryString["dest"] != null) txtSearch.Text = Request.QueryString["dest"];
            if (Request.QueryString["dept"] != null && ddlFilterDept.Items.FindByValue(Request.QueryString["dept"]) != null)
                ddlFilterDept.SelectedValue = Request.QueryString["dept"];
            if (Request.QueryString["category"] != null && ddlCategory.Items.FindByValue(Request.QueryString["category"]) != null)
                ddlCategory.SelectedValue = Request.QueryString["category"];
            if (Request.QueryString["season"] != null && ddlSeason.Items.FindByValue(Request.QueryString["season"]) != null)
                ddlSeason.SelectedValue = Request.QueryString["season"];

            LoadPackages();
        }
    }

    private void LoadFilterDropdowns()
    {
        try
        {
            DataTable dtCat = DbHelper.ExecuteQuery("SELECT DISTINCT category FROM service WHERE category IS NOT NULL AND LTRIM(RTRIM(category)) <> '' ORDER BY category ASC");
            ddlCategory.Items.Clear();
            ddlCategory.Items.Add(new ListItem("All Categories", ""));
            foreach (DataRow r in dtCat.Rows)
                ddlCategory.Items.Add(new ListItem(r["category"].ToString(), r["category"].ToString()));

            DataTable dtDept = DbHelper.ExecuteQuery("SELECT DISTINCT dept FROM service WHERE dept IS NOT NULL AND LTRIM(RTRIM(dept)) <> '' ORDER BY dept ASC");
            ddlFilterDept.Items.Clear();
            ddlFilterDept.Items.Add(new ListItem("All Departures", ""));
            foreach (DataRow r in dtDept.Rows)
                ddlFilterDept.Items.Add(new ListItem(r["dept"].ToString(), r["dept"].ToString()));
        }
        catch { }
    }

    private void LoadPackages()
    {
        try
        {
            string query = "SELECT * FROM service WHERE 1=1";
            var prms = new List<SqlParameter>();

            string search = txtSearch.Text.Trim();
            string cat = ddlCategory.SelectedValue;
            string dept = ddlFilterDept.SelectedValue;
            string season = ddlSeason.SelectedValue;
            string sort = ddlSort.SelectedValue;

            if (!string.IsNullOrEmpty(search))
            {
                query += " AND (sn LIKE @search OR sd LIKE @search OR dept LIKE @search OR ISNULL(category,'') LIKE @search)";
                prms.Add(new SqlParameter("@search", "%" + search + "%"));
            }
            if (!string.IsNullOrEmpty(cat))
            {
                query += " AND category = @cat";
                prms.Add(new SqlParameter("@cat", cat));
            }
            if (!string.IsNullOrEmpty(dept))
            {
                query += " AND dept = @dept";
                prms.Add(new SqlParameter("@dept", dept));
            }
            if (!string.IsNullOrEmpty(season))
            {
                query += " AND season = @season";
                prms.Add(new SqlParameter("@season", season));
            }

            if (sort == "price_asc")
            {
                query += " ORDER BY CASE WHEN ISNUMERIC(REPLACE(REPLACE(cost, ',', ''), '₹', ''))=1 THEN CAST(REPLACE(REPLACE(cost, ',', ''), '₹', '') AS DECIMAL(18,2)) ELSE 999999999 END ASC";
            }
            else if (sort == "price_desc")
            {
                query += " ORDER BY CASE WHEN ISNUMERIC(REPLACE(REPLACE(cost, ',', ''), '₹', ''))=1 THEN CAST(REPLACE(REPLACE(cost, ',', ''), '₹', '') AS DECIMAL(18,2)) ELSE 0 END DESC";
            }
            else if (sort == "rating_desc")
            {
                query += " ORDER BY ISNULL(rating, 4.5) DESC, si DESC";
            }
            else
            {
                query += " ORDER BY si DESC";
            }

            DataTable dt = DbHelper.ExecuteQuery(query, prms.ToArray());
            if (dt.Rows.Count > 0)
            {
                rptPackages.DataSource = dt;
                rptPackages.DataBind();
                rptPackages.Visible = true;
                pnlNoData.Visible = false;
                lblPackageCount.Text = "Showing <b>" + dt.Rows.Count + "</b> tour package(s)";
            }
            else
            {
                rptPackages.Visible = false;
                pnlNoData.Visible = true;
                lblPackageCount.Text = "0 packages found";
            }
        }
        catch
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT * FROM service ORDER BY si DESC");
            rptPackages.DataSource = dt;
            rptPackages.DataBind();
            rptPackages.Visible = dt.Rows.Count > 0;
            pnlNoData.Visible = dt.Rows.Count == 0;
        }
    }

    public string RenderInclusions(object incObj, int maxItems)
    {
        if (incObj == null || incObj == DBNull.Value) return "";
        string[] parts = incObj.ToString().Split(new char[] { ',' }, StringSplitOptions.RemoveEmptyEntries);
        var sb = new StringBuilder();
        for (int i = 0; i < Math.Min(parts.Length, maxItems); i++)
        {
            sb.AppendFormat("<span class='inclusion-tag'><i class='fa-solid fa-check'></i> {0}</span>",
                DbHelper.SafeHtml(parts[i].Trim()));
        }
        return sb.ToString();
    }

    protected void btnFilter_Click(object sender, EventArgs e)
    {
        LoadPackages();
    }

    protected void btnReset_Click(object sender, EventArgs e)
    {
        txtSearch.Text = "";
        ddlCategory.SelectedIndex = 0;
        ddlFilterDept.SelectedIndex = 0;
        ddlSeason.SelectedIndex = 0;
        ddlSort.SelectedIndex = 0;
        LoadPackages();
    }
}
