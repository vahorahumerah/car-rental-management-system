using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace CarRentSystem
{
    public partial class PaymentPage : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "Customer") Response.Redirect("Login.aspx");
            if (!IsPostBack) LoadBookings();
        }

        private void LoadBookings()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string q = @"SELECT b.BookingID, c.CarName, b.Status FROM Bookings b INNER JOIN Cars c ON b.CarID=c.CarID
                             WHERE b.UserID=@UserID";
                using (SqlCommand cmd = new SqlCommand(q, con))
                {
                    cmd.Parameters.AddWithValue("@UserID", Convert.ToInt32(Session["LoginID"]));
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable(); da.Fill(dt);
                        gvBookings.DataSource = dt; gvBookings.DataBind();
                    }
                }
            }
        }

        protected void gvBookings_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Pay")
            {
                int index = Convert.ToInt32(e.CommandArgument);
                int bookingId = Convert.ToInt32(gvBookings.DataKeys[index].Value);

                using (SqlConnection con = new SqlConnection(cs))
                {
                    string q = "INSERT INTO Payments (BookingID, Amount, PaymentStatus) VALUES (@b,@amt,'Paid')";
                    using (SqlCommand cmd = new SqlCommand(q, con))
                    {
                        cmd.Parameters.AddWithValue("@b", bookingId);
                        cmd.Parameters.AddWithValue("@amt", 500); // static amount or compute based on distance
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }

                    string upd = "UPDATE Bookings SET Status='Confirmed' WHERE BookingID=@b";
                    using (SqlCommand cmd2 = new SqlCommand(upd, con))
                    {
                        cmd2.Parameters.AddWithValue("@b", bookingId);
                        cmd2.ExecuteNonQuery();
                    }
                }
                LoadBookings();
            }
        }
    }
}