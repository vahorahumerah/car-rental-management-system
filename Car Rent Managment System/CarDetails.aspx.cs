using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Car_Rent_Managment_System
{
    public partial class CarDetails : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminName"] == null)
            {
                Response.Redirect("AdminLoginPage.aspx");
                return;
            }

            lblAdminName.Text = Session["AdminName"].ToString();

            if (!IsPostBack)
                LoadCars();
        }

        private void LoadCars()
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM Cars", con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            try
            {
                SqlCommand cmd = new SqlCommand("INSERT INTO Cars (CarName, Model, Brand, Color, Price, City) VALUES (@a,@b,@c,@d,@e,@f)", con);
                cmd.Parameters.AddWithValue("@a", txtCarName.Text);
                cmd.Parameters.AddWithValue("@b", txtModel.Text);
                cmd.Parameters.AddWithValue("@c", txtBrand.Text);
                cmd.Parameters.AddWithValue("@d", txtColor.Text);
                cmd.Parameters.AddWithValue("@e", Convert.ToDecimal(txtPrice.Text));
                cmd.Parameters.AddWithValue("@f", txtCity.Text);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();

                lblMessage.Text = "✅ Car added successfully!";
                lblMessage.CssClass = "text-success fw-bold";
                ClearFields();
                LoadCars();
            }
            catch (Exception ex)
            {
                lblMessage.Text = "❌ Error: " + ex.Message;
                lblMessage.CssClass = "text-danger fw-bold";
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(GridView1.SelectedValue);
                SqlCommand cmd = new SqlCommand("UPDATE Cars SET CarName=@a, Model=@b, Brand=@c, Color=@d, Price=@e, City=@f WHERE CarID=@id", con);
                cmd.Parameters.AddWithValue("@a", txtCarName.Text);
                cmd.Parameters.AddWithValue("@b", txtModel.Text);
                cmd.Parameters.AddWithValue("@c", txtBrand.Text);
                cmd.Parameters.AddWithValue("@d", txtColor.Text);
                cmd.Parameters.AddWithValue("@e", Convert.ToDecimal(txtPrice.Text));
                cmd.Parameters.AddWithValue("@f", txtCity.Text);
                cmd.Parameters.AddWithValue("@id", id);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();

                lblMessage.Text = "✅ Car updated successfully!";
                lblMessage.CssClass = "text-success fw-bold";
                ClearFields();
                LoadCars();
            }
            catch (Exception ex)
            {
                lblMessage.Text = "❌ Error: " + ex.Message;
                lblMessage.CssClass = "text-danger fw-bold";
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(GridView1.SelectedValue);
                SqlCommand cmd = new SqlCommand("DELETE FROM Cars WHERE CarID=@id", con);
                cmd.Parameters.AddWithValue("@id", id);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();

                lblMessage.Text = "🗑️ Car deleted successfully!";
                lblMessage.CssClass = "text-success fw-bold";
                ClearFields();
                LoadCars();
            }
            catch (Exception ex)
            {
                lblMessage.Text = "❌ Error: " + ex.Message;
                lblMessage.CssClass = "text-danger fw-bold";
            }
        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow row = GridView1.SelectedRow;
            txtCarName.Text = row.Cells[1].Text;
            txtModel.Text = row.Cells[2].Text;
            txtBrand.Text = row.Cells[3].Text;
            txtColor.Text = row.Cells[4].Text;
            txtPrice.Text = row.Cells[5].Text;
            txtCity.Text = row.Cells[6].Text;
        }

        private void ClearFields()
        {
            txtCarName.Text = txtModel.Text = txtBrand.Text = txtColor.Text = txtPrice.Text = txtCity.Text = "";
        }
        protected void btnBack_Click(object sender, EventArgs e)
        {
            if (Session["Role"].ToString() == "Admin")
                Response.Redirect("AdminHome.aspx");
            else
                Response.Redirect("Login.aspx");
        }
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("AdminLoginPage.aspx");
        }
    }
}