using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Car_Rent_Managment_System
{
    public partial class DriverRides : Page
    {
        SqlConnection con = new SqlConnection(
            "Data Source=YOUR_SERVER;Initial Catalog=YOUR_DB;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadRides();
        }

        void LoadRides()
        {
            SqlDataAdapter da = new SqlDataAdapter(
                "SELECT * FROM BookingTable WHERE DriverID=1", con);

            DataTable dt = new DataTable();
            da.Fill(dt);

            rptRides.DataSource = dt;
            rptRides.DataBind();
        }

        protected void rptRides_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string id = e.CommandArgument.ToString();

            if (e.CommandName == "accept")
            {
                SqlCommand cmd = new SqlCommand(
                    "UPDATE BookingTable SET Status='Accepted' WHERE BookingID=@id", con);
                cmd.Parameters.AddWithValue("@id", id);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
            else if (e.CommandName == "complete")
            {
                SqlCommand cmd = new SqlCommand(
                    "UPDATE BookingTable SET Status='Completed' WHERE BookingID=@id", con);
                cmd.Parameters.AddWithValue("@id", id);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            LoadRides();
        }
    }
}
