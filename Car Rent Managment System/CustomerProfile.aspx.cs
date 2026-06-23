using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

namespace CarRentSystem
{
    public partial class CustomerProfile : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
                Response.Redirect("Login.aspx");

            if (!IsPostBack)
            {
                LoadProfile();
                SetEditable(false);

                btnSave.Visible = false;
                btnCancel.Visible = false;
                filePhoto.Visible = false;
                pnlPassword.Visible = false;
            }
        }

        void LoadProfile()
        {
            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(
                    "SELECT Name, Email, Mobile, City, ProfileImage FROM Users WHERE UserID=@id", con);

                cmd.Parameters.AddWithValue("@id", userId);
                con.Open();

                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtName.Text = dr["Name"].ToString();
                    txtEmail.Text = dr["Email"].ToString();
                    txtMobile.Text = dr["Mobile"].ToString();
                    txtCity.Text = dr["City"].ToString();

                    imgPhoto.ImageUrl = dr["ProfileImage"] != DBNull.Value
                        ? "~/images/" + dr["ProfileImage"]
                        : "~/images/no-photo.png";
                }
            }
        }

        void SetEditable(bool edit)
        {
            txtName.ReadOnly = !edit;
            txtMobile.ReadOnly = !edit;
            txtCity.ReadOnly = !edit;
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            SetEditable(true);
            btnEdit.Visible = false;
            btnSave.Visible = true;
            btnCancel.Visible = true;
            filePhoto.Visible = true;
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            int userId = Convert.ToInt32(Session["UserID"]);
            string fileName = "";

            if (filePhoto.HasFile)
            {
                fileName = Guid.NewGuid() + Path.GetExtension(filePhoto.FileName);
                filePhoto.SaveAs(Server.MapPath("~/images/" + fileName));
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                string q = "UPDATE Users SET Name=@n, Mobile=@m, City=@c";

                if (fileName != "")
                    q += ", ProfileImage=@p";

                q += " WHERE UserID=@id";

                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@m", txtMobile.Text);
                cmd.Parameters.AddWithValue("@c", txtCity.Text);
                cmd.Parameters.AddWithValue("@id", userId);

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

            LoadProfile();
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            SetEditable(false);
            btnEdit.Visible = true;
            btnSave.Visible = false;
            btnCancel.Visible = false;
            filePhoto.Visible = false;
            LoadProfile();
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

                string oldPass = cmd.ExecuteScalar().ToString();

                if (oldPass != txtOldPass.Text)
                {
                    lblMessage.Text = "❌ Old password incorrect";
                    lblMessage.CssClass = "text-danger fw-bold";
                    return;
                }

                if (txtNewPass.Text != txtConfirmPass.Text)
                {
                    lblMessage.Text = "❌ Passwords do not match";
                    lblMessage.CssClass = "text-danger fw-bold";
                    return;
                }

                SqlCommand cmd2 = new SqlCommand(
                    "UPDATE Users SET Password=@p WHERE UserID=@id", con);

                cmd2.Parameters.AddWithValue("@p", txtNewPass.Text);
                cmd2.Parameters.AddWithValue("@id", userId);
                cmd2.ExecuteNonQuery();
            }

            lblMessage.Text = "✔ Password updated successfully!";
            lblMessage.CssClass = "text-success fw-bold";
            pnlPassword.Visible = false;
        }
    }
}
