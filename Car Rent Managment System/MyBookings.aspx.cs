using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace CarRentSystem
{
    public partial class MyBookings : System.Web.UI.Page
    {
        SqlConnection con;

        protected void Page_Load(object sender, EventArgs e)
        {
            con = new SqlConnection(ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString);

            // Validate session
            if (Session["Role"] == null || !Session["Role"].ToString().Equals("Customer"))
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (Session["UserID"] == null)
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
            string q = @"
                SELECT 
                    B.BookingID,
                    B.PickupArea,
                    B.DropArea,
                    B.PickupDate,
                    B.PickupTime,
                    B.Status,
                    B.Distance,
                    B.TotalAmount,
                    C.CarName,
                    C.Brand,
                    ISNULL(C.CarPic, 'images/noimage.png') AS Photo
                FROM Bookings B
                INNER JOIN Cars C ON B.CarID = C.CarID
                WHERE B.UserID = @uid
                ORDER BY B.BookingID DESC
            ";

            SqlCommand cmd = new SqlCommand(q, con);
            cmd.Parameters.AddWithValue("@uid", Convert.ToInt32(Session["UserID"]));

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
                case "Confirmed": return "#007bff";
                case "Completed": return "#28a745";
                case "Cancelled": return "#dc3545";
                default: return "#6c757d";
            }
        }
    }
}
