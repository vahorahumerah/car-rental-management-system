using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;

namespace CarRentSystem
{
    public partial class AdminAddDriver : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\Project_1\Car Rent Managment System\Car Rent Managment System\App_Data\Database2.mdf;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDrivers();
            }
        }
        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminHome.aspx");
        }


        // ---------------- LOAD GRID ----------------
        void LoadDrivers()
        {
            using (SqlConnection conn = new SqlConnection(con.ConnectionString))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Drivers ORDER BY DriverID DESC", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvDrivers.DataSource = dt;
                gvDrivers.DataBind();
            }
        }

        // ---------------- CLEAR FORM ----------------
        void ClearForm()
        {
            txtName.Text = "";
            txtAddress.Text = "";
            txtContact.Text = "";
            txtLicenseNo.Text = "";
            txtCity.Text = "";
            imgPreview.Src = "";
            hfDriverID.Value = "";
            ViewState["OldPhoto"] = null;
            lblMsg.Text = "";
        }

        // ---------------- SAVE PHOTO ----------------
        string SavePhoto()
        {
            if (fuPhoto.HasFile)
            {
                string fileName = "/Images/" + Guid.NewGuid() + Path.GetExtension(fuPhoto.FileName);
                fuPhoto.SaveAs(Server.MapPath(fileName));
                return fileName;
            }
            return "";
        }

        // ---------------- ADD DRIVER ----------------
        protected void btnAdd_Click(object sender, EventArgs e)
        {
            // VALIDATION
            if (txtName.Text.Trim() == "" ||
                txtContact.Text.Trim() == "" ||
                txtLicenseNo.Text.Trim() == "" ||
                txtCity.Text.Trim() == "")
            {
                lblMsg.Text = "⚠ Please fill all required fields!";
                return;
            }

            if (!fuPhoto.HasFile)
            {
                lblMsg.Text = "⚠ Please upload driver photo!";
                return;
            }

            if (txtContact.Text.Length < 10)
            {
                lblMsg.Text = "⚠ Invalid contact number!";
                return;
            }

            string photo = SavePhoto();

            using (SqlCommand cmd = new SqlCommand(
                "INSERT INTO Drivers (Name,Address,Contact,LicenseNo,City,Photo,Status) VALUES (@n,@a,@c,@l,@city,@photo,'Available')", con))
            {
                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@a", txtAddress.Text);
                cmd.Parameters.AddWithValue("@c", txtContact.Text);
                cmd.Parameters.AddWithValue("@l", txtLicenseNo.Text);
                cmd.Parameters.AddWithValue("@city", txtCity.Text);
                cmd.Parameters.AddWithValue("@photo", photo);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            lblMsg.CssClass = "text-success";
            lblMsg.Text = "✔ Driver Added Successfully!";
            ClearForm();
            LoadDrivers();
        }

        // ---------------- UPDATE DRIVER ----------------
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (txtName.Text.Trim() == "" ||
                txtContact.Text.Trim() == "" ||
                txtLicenseNo.Text.Trim() == "" ||
                txtCity.Text.Trim() == "")
            {
                lblMsg.Text = "⚠ Please fill all required fields!";
                return;
            }

            if (txtContact.Text.Length < 10)
            {
                lblMsg.Text = "⚠ Invalid contact number!";
                return;
            }

            string newPhoto = SavePhoto();
            string oldPhoto = ViewState["OldPhoto"] != null ? ViewState["OldPhoto"].ToString() : "";
            string finalPhoto = newPhoto == "" ? oldPhoto : newPhoto;

            using (SqlCommand cmd = new SqlCommand(
                "UPDATE Drivers SET Name=@n,Address=@a,Contact=@c,LicenseNo=@l,City=@city,Photo=@photo WHERE DriverID=@id", con))
            {
                cmd.Parameters.AddWithValue("@id", hfDriverID.Value);
                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@a", txtAddress.Text);
                cmd.Parameters.AddWithValue("@c", txtContact.Text);
                cmd.Parameters.AddWithValue("@l", txtLicenseNo.Text);
                cmd.Parameters.AddWithValue("@city", txtCity.Text);
                cmd.Parameters.AddWithValue("@photo", finalPhoto);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            lblMsg.CssClass = "text-success";
            lblMsg.Text = "✔ Driver Updated Successfully!";

            btnAdd.Visible = true;
            btnUpdate.Visible = false;
            btnCancel.Visible = false;

            ClearForm();
            LoadDrivers();
        }

        // ---------------- CANCEL EDIT ----------------
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
            btnAdd.Visible = true;
            btnUpdate.Visible = false;
            btnCancel.Visible = false;
        }

        // ---------------- GRID COMMANDS ----------------
        protected void gvDrivers_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            // ----- EDIT -----
            if (e.CommandName == "editDriver")
            {
                using (SqlCommand cmd = new SqlCommand("SELECT * FROM Drivers WHERE DriverID=@id", con))
                {
                    cmd.Parameters.AddWithValue("@id", id);
                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        hfDriverID.Value = dr["DriverID"].ToString();
                        txtName.Text = dr["Name"].ToString();
                        txtAddress.Text = dr["Address"].ToString();
                        txtContact.Text = dr["Contact"].ToString();
                        txtLicenseNo.Text = dr["LicenseNo"].ToString();
                        txtCity.Text = dr["City"].ToString();
                        imgPreview.Src = dr["Photo"].ToString();

                        ViewState["OldPhoto"] = dr["Photo"].ToString();
                    }
                    con.Close();
                }

                btnAdd.Visible = false;
                btnUpdate.Visible = true;
                btnCancel.Visible = true;
            }

            // ----- DELETE -----
            if (e.CommandName == "deleteDriver")
            {
                try
                {
                    using (SqlCommand cmd = new SqlCommand("DELETE FROM Drivers WHERE DriverID=@id", con))
                    {
                        cmd.Parameters.AddWithValue("@id", id);

                        con.Open();
                        cmd.ExecuteNonQuery();
                        con.Close();
                    }

                    lblMsg.CssClass = "text-success";
                    lblMsg.Text = "Driver Deleted Successfully!";
                }
                catch (SqlException ex)
                {
                    // Check FK error
                    if (ex.Number == 547)
                    {
                        lblMsg.CssClass = "text-danger";
                        lblMsg.Text = "This driver cannot be deleted because it is assigned in bookings/trips!";
                    }
                    else
                    {
                        lblMsg.Text = "Error: " + ex.Message;
                    }
                }

                LoadDrivers();
            }

        }
    }
}
