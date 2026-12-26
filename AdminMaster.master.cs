using System;
using System.Web.UI;

public partial class AdminMaster : System.Web.UI.MasterPage
{
    public int CountTours = 0;
    public int CountBookings = 0;
    public int CountHotels = 0;
    public int CountEvents = 0;
    public int CountCoupons = 0;
    public int CountContacts = 0;
    public int CountFeedback = 0;

    protected void Page_Init(object sender, EventArgs e)
    {
        if (Session["admin"] == null)
        {
            Response.Redirect("login.aspx");
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["admin"] != null)
        {
            string u = Session["admin"].ToString();
            litAdminUser.Text = DbHelper.SafeHtml(u);
            litAvatarChar.Text = DbHelper.SafeFirstChar(u, "A");
        }

        CountTours = DbHelper.GetTableCount("service");
        CountBookings = DbHelper.GetTableCount("booking");
        CountHotels = DbHelper.GetTableCount("hotels");
        CountEvents = DbHelper.GetTableCount("event");
        CountCoupons = DbHelper.GetTableCount("coupons");
        CountContacts = DbHelper.GetTableCount("contact");
        CountFeedback = DbHelper.GetTableCount("feedback");
    }

    public string NavActive(string page)
    {
        string path = Request.Path ?? "";
        return path.EndsWith(page, StringComparison.OrdinalIgnoreCase) ? "active" : "";
    }
}
