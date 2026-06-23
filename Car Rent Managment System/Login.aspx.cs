using System;
using System.Data.SqlClient;
using System.Configuration;

namespace CarRentSystem
{
    public partial class Login : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string user = txtUser.Text.Trim();
            string pass = txtPass.Text.Trim();

            if (user == "" || pass == "")
            {
                lblMessage.Text = "Enter Username and Password.";
                return;
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                string query = @"SELECT UserID, Name, Role
                         FROM Users WHERE (Email=@u OR Name=@u) AND Password=@p";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@u", user);
                cmd.Parameters.AddWithValue("@p", pass);

                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    int userId = Convert.ToInt32(dr["UserID"]);
                    string userName = dr["Name"].ToString();
                    string role = dr["Role"].ToString();

                    // store in session
                    Session["UserID"] = userId;
                    Session["UserName"] = userName;
                    Session["Role"] = role;

                    dr.Close(); // <-- safe

                    // Driver special case
                    if (role == "Driver")
                    {
                        SqlCommand cmd2 = new SqlCommand(
                            "SELECT DriverID FROM Drivers WHERE UserID=@uid", con);

                        cmd2.Parameters.AddWithValue("@uid", userId);

                        object dID = cmd2.ExecuteScalar();

                        if (dID == null)
                        {
                            lblMessage.Text = "Driver profile incomplete!";
                            return;
                        }

                        Session["DriverID"] = dID;
                        Response.Redirect("DriverHome.aspx");
                        return;
                    }

                    // Admin
                    if (role == "Admin")
                    {
                        Response.Redirect("AdminHome.aspx");
                        return;
                    }

                    // Customer
                    Response.Redirect("CustomerHome.aspx");
                    return;
                }
                else
                {
                    lblMessage.Text = "Invalid Username or Password.";
                }
            }
        }

    }
}