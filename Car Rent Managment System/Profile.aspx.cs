using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace CarRentSystem
{
    public partial class Profile : System.Web.UI.Page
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
                LoadProfile();
        }

        private void LoadProfile()
        {
            int uid = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection con = new SqlConnection(cs))
            {
                string q = "SELECT Name, Email, Mobile, ProfilePic, Password FROM Users WHERE UserID=@u";
                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@u", uid);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    txtName.Text = dr["Name"].ToString();
                    txtEmail.Text = dr["Email"].ToString();
                    txtMobile.Text = dr["Mobile"].ToString();

                    imgPhoto.ImageUrl = "profile/" + dr["ProfilePic"].ToString();
                    ViewState["OldPassword"] = dr["Password"].ToString();
                    ViewState["OldPhoto"] = dr["ProfilePic"].ToString();
                }
                dr.Close();
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int uid = Convert.ToInt32(Session["UserID"]);
            string filename;

            if (filePhoto.HasFile)
            {
                filename = DateTime.Now.Ticks + "_" + filePhoto.FileName;
                filePhoto.SaveAs(Server.MapPath("profile/" + filename));
            }
            else
            {
                filename = ViewState["OldPhoto"].ToString();
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                string q = @"UPDATE Users SET Name=@n, Mobile=@m, ProfilePic=@p WHERE UserID=@u";

                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@m", txtMobile.Text);
                cmd.Parameters.AddWithValue("@p", filename);
                cmd.Parameters.AddWithValue("@u", uid);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            lblMsg.Text = "Profile updated successfully!";
            LoadProfile();
        }

        protected void btnChangePass_Click(object sender, EventArgs e)
        {
            string old = ViewState["OldPassword"].ToString();

            if (txtOldPass.Text != old)
            {
                lblMsg.Text = "Old password is incorrect!";
                return;
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                string q = "UPDATE Users SET Password=@p WHERE UserID=@u";
                SqlCommand cmd = new SqlCommand(q, con);

                cmd.Parameters.AddWithValue("@p", txtNewPass.Text);
                cmd.Parameters.AddWithValue("@u", Session["UserID"]);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            lblMsg.Text = "Password changed successfully!";
        }
    }
}
