using System;
using System.Configuration;
using System.Data.SqlClient;

namespace CarRentSystem
{
    public partial class Booking : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
                LoadCarDetails();
        }

        private void LoadCarDetails()
        {
            if (!int.TryParse(Request.QueryString["CarID"], out int carId))
            {
                lblMsg.Text = "Car not selected!";
                return;
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                string q = "SELECT CarName, PricePerKm FROM Cars WHERE CarID=@id";
                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@id", carId);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    txtCarName.Text = dr["CarName"].ToString();
                    txtPricePerKm.Text = dr["PricePerKm"].ToString();
                }
                dr.Close();
            }

            txtPickupDate.Text = Request.QueryString["date"] ?? "";
            txtPickupTime.Text = Request.QueryString["time"] ?? "";
        }

        protected void btnCalc_Click(object sender, EventArgs e)
        {
            if (!decimal.TryParse(txtKM.Text, out decimal km))
            {
                lblMsg.Text = "Enter valid KM!";
                return;
            }

            if (!decimal.TryParse(txtPricePerKm.Text, out decimal price))
            {
                lblMsg.Text = "Invalid price!";
                return;
            }

            txtTotal.Text = (km * price).ToString("0.00");
        }

        protected void btnBook_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtPickup.Text) || string.IsNullOrEmpty(txtDrop.Text))
            {
                lblMsg.Text = "Enter pickup & drop location!";
                return;
            }

            if (!decimal.TryParse(txtKM.Text, out decimal km) ||
                !decimal.TryParse(txtTotal.Text, out decimal total))
            {
                lblMsg.Text = "Calculate amount first!";
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);
            int carId = Convert.ToInt32(Request.QueryString["CarID"]);
            DateTime pickupDate = Convert.ToDateTime(txtPickupDate.Text);
            TimeSpan pickupTime = TimeSpan.Parse(txtPickupTime.Text);

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                // ===================== 🔴 STEP-1: CHECK 5 HOUR BOOKING =====================
                SqlCommand checkCmd = new SqlCommand(@"
            IF EXISTS (
                SELECT 1 FROM Bookings
                WHERE CarID = @CarID
                AND PickupDate = @PickupDate
                AND @PickupTime BETWEEN PickupTime AND DATEADD(HOUR, 5, PickupTime)
                AND Status IN ('Pending','Confirmed')
            )
            BEGIN
                SELECT 1
            END
            ELSE
            BEGIN
                SELECT 0
            END", con);

                checkCmd.Parameters.AddWithValue("@CarID", carId);
                checkCmd.Parameters.AddWithValue("@PickupDate", pickupDate);
                checkCmd.Parameters.AddWithValue("@PickupTime", pickupTime);

                int alreadyBooked = Convert.ToInt32(checkCmd.ExecuteScalar());

                if (alreadyBooked == 1)
                {
                    lblMsg.Text = "❌ This car is already booked for selected time.";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    return;
                }
                // ===================== 🔴 CHECK END =====================

                // ===================== 🟢 STEP-2: FETCH DRIVER =====================
                int driverId = 0;
                SqlCommand getDriver = new SqlCommand("SELECT DriverID FROM Cars WHERE CarID=@cid", con);
                getDriver.Parameters.AddWithValue("@cid", carId);

                object result = getDriver.ExecuteScalar();
                if (result == null || result == DBNull.Value)
                {
                    lblMsg.Text = "Error: This car has no driver assigned!";
                    return;
                }

                driverId = Convert.ToInt32(result);

                // ===================== 🟢 STEP-3: INSERT BOOKING =====================
                SqlCommand cmd = new SqlCommand(@"
            INSERT INTO Bookings
            (UserID, CarID, DriverID, PickupArea, DropArea, PickupDate, PickupTime, Distance, TotalAmount, Status)
            VALUES
            (@u, @c, @d, @p, @dr, @pd, @pt, @km, @t, 'Pending')", con);

                cmd.Parameters.AddWithValue("@u", userId);
                cmd.Parameters.AddWithValue("@c", carId);
                cmd.Parameters.AddWithValue("@d", driverId);
                cmd.Parameters.AddWithValue("@p", txtPickup.Text);
                cmd.Parameters.AddWithValue("@dr", txtDrop.Text);
                cmd.Parameters.AddWithValue("@pd", pickupDate);
                cmd.Parameters.AddWithValue("@pt", pickupTime);
                cmd.Parameters.AddWithValue("@km", km);
                cmd.Parameters.AddWithValue("@t", total);

                cmd.ExecuteNonQuery();
            }

            ClientScript.RegisterStartupScript(
                this.GetType(),
                "BookSuccess",
                "alert('Booking Successful!'); window.location='MyBookings.aspx';",
                true
            );
        }


    }
}