using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace CarRent
{
    public partial class Register : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUsers();
            }
        }

        void LoadUsers()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Users", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        protected void btnCreate_Click(object sender, EventArgs e)
        {
            if (ddlRole.SelectedValue == "")
            {
                lblMessage.Text = "⚠️ Please select a role.";
                return;
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "INSERT INTO Users(Name, Email, Mobile, Password, Role) VALUES(@Name, @Email, @Mobile, @Password, @Role)";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Name", txtName.Text);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@Mobile", txtMobile.Text);
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text);
                cmd.Parameters.AddWithValue("@Role", ddlRole.SelectedValue);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            lblMessage.Text = "✅ User Created Successfully!";
            LoadUsers();
        }

        protected void btnRead_Click(object sender, EventArgs e)
        {
            LoadUsers();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "UPDATE Users SET Name=@Name, Email=@Email, Mobile=@Mobile, Password=@Password, Role=@Role WHERE Email=@Email";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Name", txtName.Text);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@Mobile", txtMobile.Text);
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text);
                cmd.Parameters.AddWithValue("@Role", ddlRole.SelectedValue);

                con.Open();
                int rows = cmd.ExecuteNonQuery();
                con.Close();

                lblMessage.Text = rows > 0 ? "✅ User Updated Successfully!" : "⚠️ User not found!";
            }

            LoadUsers();
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "DELETE FROM Users WHERE Email=@Email";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);

                con.Open();
                int rows = cmd.ExecuteNonQuery();
                con.Close();

                lblMessage.Text = rows > 0 ? "🗑️ User Deleted Successfully!" : "⚠️ User not found!";
            }

            LoadUsers();
        }
    }
}
