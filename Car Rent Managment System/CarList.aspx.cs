using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace CarRentSystem
{
    public partial class CarList : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (!string.IsNullOrEmpty(Request.QueryString["date"]))
                    txtDate.Text = Request.QueryString["date"];

                if (!string.IsNullOrEmpty(Request.QueryString["time"]))
                    txtTime.Text = Request.QueryString["time"];

                LoadCars();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadCars();
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("CustomerHome.aspx");
        }

        private void LoadCars()
        {
            string date = txtDate.Text;
            string time = txtTime.Text;
            string search = txtSearch.Text.Trim();

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"
                SELECT c.CarID, c.CarName, c.Brand, c.Model, c.PricePerKm, c.CarPic
                FROM Cars c
                WHERE
                    (@s = '' OR c.CarName LIKE '%' + @s + '%' OR c.Brand LIKE '%' + @s + '%')
                    AND
                    (
                        @d = '' OR @t = ''
                        OR NOT EXISTS
                        (
                            SELECT 1
                            FROM Bookings b
                            WHERE b.CarID = c.CarID
                            AND b.Status IN ('Pending','Confirmed')
                            AND b.PickupDate = @d
                            AND
                            (
                                CAST(@t AS TIME)
                                BETWEEN b.PickupTime
                                AND DATEADD(HOUR, 5, b.PickupTime)
                            )
                        )
                    )";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@s", search);
                cmd.Parameters.AddWithValue("@d", date);
                cmd.Parameters.AddWithValue("@t", time);

                DataTable dt = new DataTable();
                new SqlDataAdapter(cmd).Fill(dt);

                rptCars.DataSource = dt;
                rptCars.DataBind();
            }
        }

        protected void rptCars_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Book")
            {
                string carId = e.CommandArgument.ToString();
                string d = txtDate.Text;
                string t = txtTime.Text;

                Response.Redirect($"Booking.aspx?CarID={carId}&date={d}&time={t}");
            }
        }
    }
}
