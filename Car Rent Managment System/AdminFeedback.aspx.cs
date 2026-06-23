using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace CarRentSystem
{
    public partial class AdminFeedback : Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
                {
                    Response.Redirect("Login.aspx");
                    return;
                }

                LoadFeedbacks();
            }
        }

        private void LoadFeedbacks()
        {
            try
            {
                SqlCommand cmd = new SqlCommand(@"
                    SELECT F.FeedbackID, U.Name AS UserDisplayName, F.Message, F.Date
                    FROM Feedback F
                    INNER JOIN Users U ON F.UserID = U.UserID
                    ORDER BY F.Date DESC", con);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
            catch (Exception ex)
            {
                lblMsg.Text = "❌ Error loading feedbacks: " + ex.Message;
                lblMsg.CssClass = "text-danger fw-bold";
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            if (Session["Role"].ToString() == "Admin")
                Response.Redirect("AdminHome.aspx");
            else
                Response.Redirect("Login.aspx");
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}
