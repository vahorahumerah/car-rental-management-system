using System;

namespace CarRentSystem
{
    public partial class AdminHome : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["Role"] != null)
                {
                    string role = Session["Role"].ToString();

                    if (role == "Admin")
                        lnkDashboard.NavigateUrl = "AdminHome.aspx";

                    else if (role == "Customer")
                        lnkDashboard.NavigateUrl = "CustomerHome.aspx";

                    else if (role == "Driver")
                        lnkDashboard.NavigateUrl = "DriverHome.aspx";
                }
                else
                {
                    lnkDashboard.NavigateUrl = "Login.aspx";
                }
            }

            if (Session["UserName"] == null || Session["Role"].ToString() != "Admin")
                Response.Redirect("Login.aspx");

            lblAdmin.Text = Session["UserName"].ToString();
        }
    }
}
