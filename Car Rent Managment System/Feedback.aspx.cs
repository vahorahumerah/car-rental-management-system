using System;
using System.Data.SqlClient;
using System.Configuration;

namespace Car_Rent_Managment_System
{
    public partial class Feedback : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
                Response.Redirect("Login.aspx");
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                SqlCommand cmd = new SqlCommand("INSERT INTO Feedback(UserID, Message, Date) VALUES (@u, @m, GETDATE())", con);
                cmd.Parameters.AddWithValue("@u", Session["UserID"]);
                cmd.Parameters.AddWithValue("@m", txtMessage.Text);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();

                lblMessage.Text = "Thank you for your feedback!";
                txtMessage.Text = "";
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
            }
        }
    }
}
