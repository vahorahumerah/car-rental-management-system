using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace CarRentSystem
{
    public partial class BookingHistory : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "Customer")
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadBookings();
            }
        }

        void LoadBookings()
        {
            string q = @"SELECT B.*, 
                                C.CarName, 
                                C.Brand, 
                                C.CarPic 
                         FROM Bookings B
                         INNER JOIN Cars C ON B.CarID = C.CarID
                         WHERE B.UserID = @uid
                         ORDER BY B.BookingID DESC";

            SqlCommand cmd = new SqlCommand(q, con);
            cmd.Parameters.AddWithValue("@uid", Session["UserID"]);

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            rptBookings.DataSource = dt;
            rptBookings.DataBind();
        }
        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("CustomerHome.aspx");
        }
        public string GetColor(string status)
        {
            switch (status)
            {
                case "Pending": return "#ff9800";
                case "Confirmed": return "#0275d8";
                case "Completed": return "#28a745";
                case "Cancelled": return "#dc3545";
                default: return "#6c757d";
            }
        }
    }
}
