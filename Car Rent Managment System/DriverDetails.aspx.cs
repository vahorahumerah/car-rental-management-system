using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Xml.Linq;

namespace CarRentSystem
{
    public partial class DriverDetails : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadDrivers();
        }

        void LoadDrivers()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Drivers ORDER BY DriverID DESC", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvDrivers.DataSource = dt;
                gvDrivers.DataBind();
            }
        }

        // -------------------------------
        // ADD NEW DRIVER
        // -------------------------------
        protected void btnAdd_Click(object sender, EventArgs e)
        {
            try
            {
                string fileName = SavePhoto();

                using (SqlConnection con = new SqlConnection(cs))
                {
                    SqlCommand cmd = new SqlCommand(
                        @"INSERT INTO Drivers (Name, Address, Contact, LicenseNo, City, Photo) 
                          VALUES (@Name,@Address,@Contact,@License,@City,@Photo)", con);

                    cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@Contact", txtContact.Text.Trim());
                    cmd.Parameters.AddWithValue("@License", txtLicense.Text.Trim());
                    cmd.Parameters.AddWithValue("@City", txtCity.Text.Trim());
                    cmd.Parameters.AddWithValue("@Photo", fileName);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                lblMessage.Text = "Driver Added Successfully!";
                ClearFields();
                LoadDrivers();
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
            }
        }

        // -------------------------------
        // EDIT + DELETE (GRID)
        // -------------------------------
        protected void gvDrivers_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditDriver")
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    SqlCommand cmd = new SqlCommand("SELECT * FROM Drivers WHERE DriverID=@id", con);
                    cmd.Parameters.AddWithValue("@id", id);
                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        hfDriverID.Value = dr["DriverID"].ToString();
                        txtName.Text = dr["Name"].ToString();
                        txtAddress.Text = dr["Address"].ToString();
                        txtContact.Text = dr["Contact"].ToString();
                        txtLicense.Text = dr["LicenseNo"].ToString();
                        txtCity.Text = dr["City"].ToString();
                        ViewState["OldPhoto"] = dr["Photo"].ToString();
                    }
                }

                btnAdd.Visible = false;
                btnUpdate.Visible = true;
                btnCancel.Visible = true;
            }

            else if (e.CommandName == "DeleteDriver")
            {
                DeleteDriver(id);
                LoadDrivers();
            }
        }

        // -------------------------------
        // UPDATE DRIVER
        // -------------------------------
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                string newPhoto = SavePhoto();
                string oldPhoto = ViewState["OldPhoto"]?.ToString() ?? "";

                // If no new photo uploaded → keep old one
                if (string.IsNullOrEmpty(newPhoto))
                    newPhoto = oldPhoto;

                using (SqlConnection con = new SqlConnection(cs))
                {
                    SqlCommand cmd = new SqlCommand(
                        @"UPDATE Drivers 
                          SET Name=@Name, Address=@Address, Contact=@Contact, 
                              LicenseNo=@License, City=@City, Photo=@Photo
                          WHERE DriverID=@id", con);

                    cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@Contact", txtContact.Text.Trim());
                    cmd.Parameters.AddWithValue("@License", txtLicense.Text.Trim());
                    cmd.Parameters.AddWithValue("@City", txtCity.Text.Trim());
                    cmd.Parameters.AddWithValue("@Photo", newPhoto);
                    cmd.Parameters.AddWithValue("@id", hfDriverID.Value);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                // Delete old photo if replaced
                if (!string.IsNullOrEmpty(oldPhoto) && oldPhoto != newPhoto)
                    DeletePhoto(oldPhoto);

                lblMessage.Text = "Driver Updated Successfully!";
                ClearFields();

                btnAdd.Visible = true;
                btnUpdate.Visible = false;
                btnCancel.Visible = false;

                LoadDrivers();
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Update Error: " + ex.Message;
            }
        }

        // -------------------------------
        // CANCEL BUTTON
        // -------------------------------
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearFields();

            btnAdd.Visible = true;
            btnUpdate.Visible = false;
            btnCancel.Visible = false;
        }

        // -------------------------------
        // HELPERS
        // -------------------------------
        string SavePhoto()
        {
            if (fuPhoto.HasFile)
            {
                string fileName = Guid.NewGuid() + Path.GetExtension(fuPhoto.FileName);
                string path = Server.MapPath("~/images/" + fileName);
                fuPhoto.SaveAs(path);
                return fileName;
            }
            return "";
        }

        void DeleteDriver(int id)
        {
            string photo = "";

            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand("SELECT Photo FROM Drivers WHERE DriverID=@id", con);
                cmd.Parameters.AddWithValue("@id", id);
                con.Open();
                photo = Convert.ToString(cmd.ExecuteScalar());
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM Drivers WHERE DriverID=@id", con);
                cmd.Parameters.AddWithValue("@id", id);
                con.Open();
                cmd.ExecuteNonQuery();
            }

            DeletePhoto(photo);
        }

        void DeletePhoto(string fileName)
        {
            if (!string.IsNullOrEmpty(fileName))
            {
                string path = Server.MapPath("~/images/" + fileName);
                if (File.Exists(path))
                    File.Delete(path);
            }
        }

        void ClearFields()
        {
            txtName.Text = txtAddress.Text = txtContact.Text = txtLicense.Text = txtCity.Text = "";
            hfDriverID.Value = "";
            ViewState["OldPhoto"] = null;
        }
    }
}
