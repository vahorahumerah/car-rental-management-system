using System;

namespace CarRentSystem
{
    public partial class DriverHome : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔒 Security Check
            if (Session["Role"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            string role = Session["Role"].ToString().Trim().ToLower();

            if (role != "driver")
            {
                Response.Redirect("Login.aspx");
                return;
            }

            // Driver Name Display
            lblDriver.Text = Session["Name"]?.ToString();

            if (!IsPostBack)
            {
                // Navbar Dashboard Link
                SetDashboardLink();
            }
        }

        private void SetDashboardLink()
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
    }
}
