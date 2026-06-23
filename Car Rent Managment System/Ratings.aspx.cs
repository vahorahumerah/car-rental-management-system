using System;
using System.Configuration;
using System.Data.SqlClient;

namespace CarRentSystem
{
    public partial class Rating : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
                Response.Redirect("Login.aspx");
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (hfRating.Value == "")
            {
                lblMessage.Text = "Please select a rating!";
                lblMessage.CssClass = "text-danger fw-bold";
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);
            int rating = Convert.ToInt32(hfRating.Value);

            string cs = ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(
                    "INSERT INTO Ratings(UserID, RatingValue, RatingDate) VALUES(@u,@r,GETDATE())", con);

                cmd.Parameters.AddWithValue("@u", userId);
                cmd.Parameters.AddWithValue("@r", rating);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            lblMessage.Text = "✔ Thank you for your rating!";
            lblMessage.CssClass = "text-success fw-bold";
        }
    }
}
