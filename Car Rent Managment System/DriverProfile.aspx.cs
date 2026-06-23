using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Text.RegularExpressions;

namespace CarRentSystem
{
    public partial class DriverProfile : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null)
                    Response.Redirect("Login.aspx");

                LoadDriverProfile();
            }
        }

        void LoadDriverProfile()
        {
            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(
                    "SELECT * FROM Drivers WHERE UserID=@uid", con);

                cmd.Parameters.AddWithValue("@uid", userId);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    txtName.Text = dr["Name"].ToString();
                    txtAddress.Text = dr["Address"].ToString();
                    txtContact.Text = dr["Contact"].ToString();
                    txtLicense.Text = dr["LicenseNo"].ToString();
                    txtCity.Text = dr["City"].ToString();

                    ViewState["DriverID"] = dr["DriverID"];

                    imgPhoto.ImageUrl = dr["Photo"] == DBNull.Value
                        ? "~/images/no-photo.png"
                        : "~/images/" + dr["Photo"].ToString();
                }
            }
        }

        void SetEditable(bool mode)
        {
            txtName.ReadOnly = !mode;
            txtAddress.ReadOnly = !mode;
            txtContact.ReadOnly = !mode;
            txtLicense.ReadOnly = !mode;
            txtCity.ReadOnly = !mode;
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            SetEditable(true);

            btnEdit.Visible = false;
            btnSave.Visible = true;
            btnCancel.Visible = true;
            filePhoto.Visible = true;

            lblMessage.Text = "";
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Regex.IsMatch(txtContact.Text, @"^[6-9]\d{9}$"))
            {
                lblMessage.Text = "❌ Invalid mobile number!";
                lblMessage.CssClass = "text-danger fw-bold";
                return;
            }

            int driverId = Convert.ToInt32(ViewState["DriverID"]);
            string fileName = "";

            if (filePhoto.HasFile)
            {
                fileName = Guid.NewGuid() + Path.GetExtension(filePhoto.FileName);
                filePhoto.SaveAs(Server.MapPath("~/images/" + fileName));
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"UPDATE Drivers 
                                SET Name=@n, Address=@a, Contact=@c, 
                                    LicenseNo=@l, City=@city";

                if (fileName != "")
                    query += ", Photo=@p";

                query += " WHERE DriverID=@id";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@a", txtAddress.Text);
                cmd.Parameters.AddWithValue("@c", txtContact.Text);
                cmd.Parameters.AddWithValue("@l", txtLicense.Text);
                cmd.Parameters.AddWithValue("@city", txtCity.Text);
                cmd.Parameters.AddWithValue("@id", driverId);

                if (fileName != "")
                    cmd.Parameters.AddWithValue("@p", fileName);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            lblMessage.Text = "✔ Profile updated successfully!";
            lblMessage.CssClass = "text-success fw-bold";

            SetEditable(false);
            btnEdit.Visible = true;
            btnSave.Visible = false;
            btnCancel.Visible = false;
            filePhoto.Visible = false;

            LoadDriverProfile();
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            SetEditable(false);

            btnEdit.Visible = true;
            btnSave.Visible = false;
            btnCancel.Visible = false;
            filePhoto.Visible = false;

            LoadDriverProfile();
        }

        protected void btnShowPasswordBox_Click(object sender, EventArgs e)
        {
            pnlPassword.Visible = true;
        }

        protected void btnChangePass_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(
                    "SELECT Password FROM Users WHERE UserID=@id", con);

                cmd.Parameters.AddWithValue("@id", userId);
                con.Open();
                string oldPass = cmd.ExecuteScalar()?.ToString();
                con.Close();

                if (oldPass != txtOldPass.Text)
                {
                    lblMessage.Text = "❌ Old password incorrect!";
                    lblMessage.CssClass = "text-danger fw-bold";
                    return;
                }

                if (txtNewPass.Text != txtConfirmPass.Text)
                {
                    lblMessage.Text = "❌ Password mismatch!";
                    lblMessage.CssClass = "text-danger fw-bold";
                    return;
                }

                SqlCommand cmd2 = new SqlCommand(
                    "UPDATE Users SET Password=@p WHERE UserID=@id", con);

                cmd2.Parameters.AddWithValue("@p", txtNewPass.Text);
                cmd2.Parameters.AddWithValue("@id", userId);

                con.Open();
                cmd2.ExecuteNonQuery();
                con.Close();

                lblMessage.Text = "✔ Password updated successfully!";
                lblMessage.CssClass = "text-success fw-bold";
                pnlPassword.Visible = false;
            }
        }
    }
}
