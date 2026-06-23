using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;

namespace CarRentSystem
{
    public partial class AdminCarManagement : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\Project_1\Car Rent Managment System\Car Rent Managment System\App_Data\Database2.mdf;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCars();
            }
        }

        // Load Cars
        void LoadCars()
        {
            using (SqlConnection conn = new SqlConnection(con.ConnectionString))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Cars ORDER BY CarID DESC", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvCars.DataSource = dt;
                gvCars.DataBind();
            }
        }

        // Clear Form
        void ClearForm()
        {
            txtCarName.Text = "";
            txtModel.Text = "";
            txtBrand.Text = "";
            txtColor.Text = "";
            txtPrice.Text = "";
            txtCity.Text = "";
            imgPreview.Src = "";
            hfCarID.Value = "";
        }

        // ================== VALIDATION ===================
        private bool ValidateForm()
        {
            if (string.IsNullOrWhiteSpace(txtCarName.Text))
            {
                lblMsg.Text = "Car Name is required!";
                return false;
            }

            if (string.IsNullOrWhiteSpace(txtModel.Text))
            {
                lblMsg.Text = "Model is required!";
                return false;
            }

            if (string.IsNullOrWhiteSpace(txtBrand.Text))
            {
                lblMsg.Text = "Brand is required!";
                return false;
            }

            if (string.IsNullOrWhiteSpace(txtColor.Text))
            {
                lblMsg.Text = "Color is required!";
                return false;
            }

            if (string.IsNullOrWhiteSpace(txtPrice.Text))
            {
                lblMsg.Text = "Price per KM is required!";
                return false;
            }
            decimal price;
            if (!decimal.TryParse(txtPrice.Text, out price))
            {
                lblMsg.Text = "Price must be a valid number!";
                return false;
            }


            if (string.IsNullOrWhiteSpace(txtCity.Text))
            {
                lblMsg.Text = "City is required!";
                return false;
            }

            // Image validation only for ADD
            //    if (btnAdd.Visible == true)
            //    {
            //        if (!fuImage.HasFile)
            //        {
            //            lblMsg.Text = "Please upload a car image!";
            //            return false;
            //        }

            //        string ext = Path.GetExtension(fuImage.FileName).ToLower();

            //        {
            //            lblMsg.Text = "images add!";
            //            return false;
            //        }
            //    }

            return true;
        }

         //================== ADD CAR ===================
        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (!ValidateForm())
            {
                lblMsg.CssClass = "text-danger";
                return;
            }

            string fileName = "/Images/" + Guid.NewGuid() + Path.GetExtension(fuImage.FileName);
            fuImage.SaveAs(Server.MapPath(fileName));

            using (SqlCommand cmd = new SqlCommand("INSERT INTO Cars(CarName,Model,Brand,Color,PricePerKm,City,CarPic) VALUES(@n,@m,@b,@c,@p,@city,@img)", con))
            {
                cmd.Parameters.AddWithValue("@n", txtCarName.Text);
                cmd.Parameters.AddWithValue("@m", txtModel.Text);
                cmd.Parameters.AddWithValue("@b", txtBrand.Text);
                cmd.Parameters.AddWithValue("@c", txtColor.Text);
                cmd.Parameters.AddWithValue("@p", txtPrice.Text);
                cmd.Parameters.AddWithValue("@city", txtCity.Text);
                cmd.Parameters.AddWithValue("@img", fileName);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            lblMsg.CssClass = "text-success";
            lblMsg.Text = "Car Added Successfully!";
            ClearForm();
            LoadCars();
        }

        // ================== UPDATE CAR ===================
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            string imgPath = imgPreview.Src;

            if (fuImage.HasFile)
            {
                imgPath = "/Images/" + Guid.NewGuid() + Path.GetExtension(fuImage.FileName);
                fuImage.SaveAs(Server.MapPath(imgPath));
            }

            using (SqlCommand cmd = new SqlCommand("UPDATE Cars SET CarName=@n,Model=@m,Brand=@b,Color=@c,PricePerKm=@p,City=@city,CarPic=@img WHERE CarID=@id", con))
            {
                cmd.Parameters.AddWithValue("@id", hfCarID.Value);
                cmd.Parameters.AddWithValue("@n", txtCarName.Text);
                cmd.Parameters.AddWithValue("@m", txtModel.Text);
                cmd.Parameters.AddWithValue("@b", txtBrand.Text);
                cmd.Parameters.AddWithValue("@c", txtColor.Text);
                cmd.Parameters.AddWithValue("@p", txtPrice.Text);
                cmd.Parameters.AddWithValue("@city", txtCity.Text);
                cmd.Parameters.AddWithValue("@img", imgPath);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            lblMsg.CssClass = "text-success";
            lblMsg.Text = "Car Updated Successfully!";
            btnAdd.Visible = true;
            btnUpdate.Visible = false;
            btnCancel.Visible = false;

            ClearForm();
            LoadCars();
        }

        // Cancel Editing
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
            btnAdd.Visible = true;
            btnUpdate.Visible = false;
            btnCancel.Visible = false;
        }

        // ================== GRID (EDIT / DELETE) ===================
        protected void gvCars_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "editCar")
            {
                using (SqlCommand cmd = new SqlCommand("SELECT * FROM Cars WHERE CarID=@id", con))
                {
                    cmd.Parameters.AddWithValue("@id", id);
                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        hfCarID.Value = dr["CarID"].ToString();
                        txtCarName.Text = dr["CarName"].ToString();
                        txtModel.Text = dr["Model"].ToString();
                        txtBrand.Text = dr["Brand"].ToString();
                        txtColor.Text = dr["Color"].ToString();
                        txtPrice.Text = dr["PricePerKm"].ToString();
                        txtCity.Text = dr["City"].ToString();
                        imgPreview.Src = dr["CarPic"].ToString();
                    }
                    con.Close();
                }

                btnAdd.Visible = false;
                btnUpdate.Visible = true;
                btnCancel.Visible = true;
            }

            if (e.CommandName == "deleteCar")
            {
                using (SqlCommand cmd = new SqlCommand("DELETE FROM Cars WHERE CarID=@id", con))
                {
                    cmd.Parameters.AddWithValue("@id", id);
                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

                lblMsg.CssClass = "text-success";
                lblMsg.Text = "Car Deleted!";
                LoadCars();
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminHome.aspx");
        }
    }
}
