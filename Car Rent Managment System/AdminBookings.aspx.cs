using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace CarRentSystem
{
    public partial class AdminBookings : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
                LoadBookings();
        }

        void LoadBookings()
        {
            string q = @"
            SELECT B.*, 
                   C.CarName, 
                   U.Name AS CustomerName,
                   D.Name AS DriverName
            FROM Bookings B
            LEFT JOIN Cars C ON B.CarID = C.CarID
            LEFT JOIN Users U ON B.UserID = U.UserID
            LEFT JOIN Drivers D ON B.DriverID = D.DriverID
            ORDER BY B.BookingID DESC";

            SqlDataAdapter da = new SqlDataAdapter(q, con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            gvBookings.DataSource = dt;
            gvBookings.DataBind();
        }

        protected void gvBookings_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandArgument == null) return;

            int id = Convert.ToInt32(e.CommandArgument);
            string status = "";
            if (e.CommandArgument == null) return;


            switch (e.CommandName)
            {
                case "approve":
                    status = "Accepted";
                    break;
                case "complete":
                    status = "Completed";
                    break;
                case "cancel":
                    status = "Cancelled";
                    break;
            }

            if (status == null) return;

            if (e.CommandName == "approve") status = "Accepted";
            if (e.CommandName == "complete") status = "Completed";
            if (e.CommandName == "cancel") status = "Cancelled";

            string q = "UPDATE Bookings SET Status=@st WHERE BookingID=@id";

            SqlCommand cmd = new SqlCommand(q, con);
            cmd.Parameters.AddWithValue("@st", status);
            cmd.Parameters.AddWithValue("@id", id);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            LoadBookings();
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


        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminHome.aspx");
        }
    }
}