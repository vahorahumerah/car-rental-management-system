using System;
using System.Data.SqlClient;
using System.Configuration;

namespace CarRentSystem
{
    public partial class Registration : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                driverFields.Visible = false;
        }

        protected void ddlRole_SelectedIndexChanged(object sender, EventArgs e)
        {
            driverFields.Visible = ddlRole.SelectedValue == "Driver";
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (txtPass.Text != txtCPass.Text)
            {
                lblMsg.Text = "Passwords do not match!";
                return;
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                SqlCommand checkEmail = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email=@e", con);
                checkEmail.Parameters.AddWithValue("@e", txtEmail.Text);

                if ((int)checkEmail.ExecuteScalar() > 0)
                {
                    lblMsg.Text = "Email already exists!";
                    return;
                }

                string role = ddlRole.SelectedValue;

                string insertUser = @"
                    INSERT INTO Users (Name, Email, Mobile, Password, Role)
                    OUTPUT INSERTED.UserID
                    VALUES (@n, @e, @m, @p, @r)";

                SqlCommand cmd = new SqlCommand(insertUser, con);
                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@e", txtEmail.Text);
                cmd.Parameters.AddWithValue("@m", txtMobile.Text);
                cmd.Parameters.AddWithValue("@p", txtPass.Text);
                cmd.Parameters.AddWithValue("@r", role);

                int newUserID = (int)cmd.ExecuteScalar();

                if (role == "Driver")
                {
                    SqlCommand cmd2 = new SqlCommand(
                        "INSERT INTO Drivers (UserID, LicenseNumber, VehicleType) VALUES (@uid, @l, @v)", con);

                    cmd2.Parameters.AddWithValue("@uid", newUserID);
                    cmd2.Parameters.AddWithValue("@l", txtLicense.Text);
                    cmd2.Parameters.AddWithValue("@v", txtVehicleType.Text);

                    cmd2.ExecuteNonQuery();
                }

                string redirectPage = role == "Driver" ? "DriverHome.aspx"
                                 : role == "Admin" ? "AdminHome.aspx"
                                 : "CustomerHome.aspx";

                string script = $"alert('Registration Successful!'); window.location='{redirectPage}';";
                ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
            }
        }
    }
}
