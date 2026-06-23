using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace CarRentSystem
{
    public partial class AssignedRides : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["DriverID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
                LoadRides();
        }

        private void LoadRides()
        {
            int driverID = Convert.ToInt32(Session["DriverID"]);

            using (SqlConnection con = new SqlConnection(cs))
            {
                string q = @"
                SELECT 
                    b.BookingID,
                    u.Name AS CustomerName,
                    b.PickupArea AS PickupLocation,
                    b.DropArea AS DropLocation,
                    b.PickupDate,
                    b.PickupTime,
                    b.Distance AS KM,
                    b.TotalAmount,
                    b.Status
                FROM Bookings b
                INNER JOIN Users u ON b.UserID = u.UserID
                WHERE b.DriverID = @d
                ORDER BY b.BookingID DESC";

                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@d", driverID);

                DataTable dt = new DataTable();
                new SqlDataAdapter(cmd).Fill(dt);

                rptRides.DataSource = dt;
                rptRides.DataBind();
            }
        }
        
        public string GetStatusColor(string st)
        {
            switch (st)
            {
                case "Pending": return "warning";
                case "Confirmed":
                case "Accepted": return "info";
                case "Started": return "primary";
                case "Completed": return "success";
                default: return "secondary";
            }
        }

        protected void rptRides_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            int bookingId = Convert.ToInt32(e.CommandArgument);

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                SqlCommand cmd = null;

                if (e.CommandName == "Accept")
                {
                    cmd = new SqlCommand("UPDATE Bookings SET Status='Accepted' WHERE BookingID=@b", con);
                }
                else if (e.CommandName == "Start")
                {
                    cmd = new SqlCommand("UPDATE Bookings SET Status='Started' WHERE BookingID=@b", con);
                }
                else if (e.CommandName == "Complete")
                {
                    cmd = new SqlCommand("UPDATE Bookings SET Status='Completed' WHERE BookingID=@b", con);
                }

                if (cmd != null)
                {
                    cmd.Parameters.AddWithValue("@b", bookingId);
                    cmd.ExecuteNonQuery();
                }
            }

            LoadRides();
            lblMsg.Text = "Ride status updated successfully!";
        }
    }
}
