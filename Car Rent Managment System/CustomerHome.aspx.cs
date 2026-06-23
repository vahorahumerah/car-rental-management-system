using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace CarRentSystem
{
    public partial class CustomerHome : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔒 Security Check
            if (Session["UserName"] == null || Session["Role"] == null ||
                Session["Role"].ToString() != "Customer")
            {
                Response.Redirect("Login.aspx");
                return;
            }

            // Username Display
            lblUser.Text = Session["UserName"].ToString();

            // 🌐 Set Dashboard Link (for navbar)
            SetDashboardLink();

            if (!IsPostBack)
            {
                LoadCars();
            }
        }

        // 🔗 Set Dashboard link based on role
        private void SetDashboardLink()
        {
            if (Session["Role"] != null)
            {
                string role = Session["Role"].ToString();

                if (role == "Admin")
                    HyperLink1.NavigateUrl = "AdminHome.aspx";

                else if (role == "Customer")
                    HyperLink1.NavigateUrl = "CustomerHome.aspx";

                else if (role == "Driver")
                    HyperLink1.NavigateUrl = "DriverHome.aspx";
            }
            //else
            {
                HyperLink1.NavigateUrl = "Login.aspx";
            }
        }

        // 🚗 Load Cars list
        private void LoadCars()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(conStr))
                {
                    string query = "SELECT * FROM Cars WHERE Status = 'Available'";

                    SqlDataAdapter da = new SqlDataAdapter(query, con);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    rptCars.DataSource = dt;
                    rptCars.DataBind();
                }
            }
            catch (Exception ex)
            {
                // Avoid crash — safe failure
            }
        }
    }
}
