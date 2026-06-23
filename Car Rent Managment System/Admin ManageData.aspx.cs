//using System;
//using System.Configuration;
//using System.Data;
//using System.Data.SqlClient;
//using System.Web.UI.WebControls;

//public partial class ManageUsers : System.Web.UI.Page
//{
//    string cs = ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString;

//    protected void Page_Load(object sender, EventArgs e)
//    {
//        if (!IsPostBack)
//        {
//            BindGrid();
//        }
//    }

//    void BindGrid()
//    {
//        using (SqlConnection con = new SqlConnection(cs))
//        {
//            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Users", con);
//            DataTable dt = new DataTable();
//            da.Fill(dt);
//            GridView1.DataSource = dt;
//            GridView1.DataBind();
//        }
//    }

//    protected void GridView1_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e)
//    {
//        GridView1.EditIndex = e.NewEditIndex;
//        BindGrid();
//    }

//    protected void GridView1_RowUpdating(object sender, System.Web.UI.WebControls.GridViewUpdateEventArgs e)
//    {
//        int userId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);

//        string name = ((System.Web.UI.WebControls.TextBox)GridView1.Rows[e.RowIndex].Cells[1].Controls[0]).Text;
//        string email = ((System.Web.UI.WebControls.TextBox)GridView1.Rows[e.RowIndex].Cells[2].Controls[0]).Text;
//        string mobile = ((System.Web.UI.WebControls.TextBox)GridView1.Rows[e.RowIndex].Cells[3].Controls[0]).Text;
//        string password = ((System.Web.UI.WebControls.TextBox)GridView1.Rows[e.RowIndex].Cells[4].Controls[0]).Text;
//        string role = ((System.Web.UI.WebControls.TextBox)GridView1.Rows[e.RowIndex].Cells[5].Controls[0]).Text;

//        using (SqlConnection con = new SqlConnection(cs))
//        {
//            string query = "UPDATE Users SET Name=@Name, Email=@Email, Mobile=@Mobile, Password=@Password, Role=@Role WHERE UserID=@UserID";
//            SqlCommand cmd = new SqlCommand(query, con);
//            cmd.Parameters.AddWithValue("@Name", name);
//            cmd.Parameters.AddWithValue("@Email", email);
//            cmd.Parameters.AddWithValue("@Mobile", mobile);
//            cmd.Parameters.AddWithValue("@Password", password);
//            cmd.Parameters.AddWithValue("@Role", role);
//            cmd.Parameters.AddWithValue("@UserID", userId);

//            con.Open();
//            cmd.ExecuteNonQuery();
//            con.Close();
//        }

//        GridView1.EditIndex = -1;
//        BindGrid();
//    }

//    protected void GridView1_RowCancelingEdit(object sender, System.Web.UI.WebControls.GridViewCancelEditEventArgs e)
//    {
//        GridView1.EditIndex = -1;
//        BindGrid();
//    }

//    protected void GridView1_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
//    {
//        int userId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);

//        using (SqlConnection con = new SqlConnection(cs))
//        {
//            string query = "DELETE FROM Users WHERE UserID=@UserID";
//            SqlCommand cmd = new SqlCommand(query, con);
//            cmd.Parameters.AddWithValue("@UserID", userId);

//            con.Open();
//            cmd.ExecuteNonQuery();
//            con.Close();
//        }
//        BindGrid();
//    }
//}
