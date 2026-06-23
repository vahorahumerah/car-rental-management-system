using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace CarRentSystem
{
    public partial class RatingList : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadRatings();
                LoadRatingSummary();
            }
        }

        void LoadRatings()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlDataAdapter da = new SqlDataAdapter(
                    "SELECT ID, UserID, RatingValue, RatingDate FROM Ratings ORDER BY RatingDate DESC", con);

                DataTable dt = new DataTable();
                da.Fill(dt);

                gvRatings.DataSource = dt;
                gvRatings.DataBind();

                lblTotal.Text = dt.Rows.Count.ToString();
                lblTotal2.Text = dt.Rows.Count.ToString();
            }
        }

        void LoadRatingSummary()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                int[] count = new int[6];
                int total = 0;
                double sum = 0;

                SqlCommand cmd = new SqlCommand(
                    "SELECT RatingValue, COUNT(*) AS Total FROM Ratings GROUP BY RatingValue", con);

                SqlDataReader dr = cmd.ExecuteReader();

                while (dr.Read())
                {
                    int rating = Convert.ToInt32(dr["RatingValue"]);
                    int qty = Convert.ToInt32(dr["Total"]);

                    if (rating >= 1 && rating <= 5)
                    {
                        count[rating] = qty;
                        total += qty;
                        sum += rating * qty;
                    }
                }
                dr.Close();

                lblAverage.Text = total == 0 ? "0.0" : (sum / total).ToString("0.0");

                lbl5.Text = count[5].ToString();
                lbl4.Text = count[4].ToString();
                lbl3.Text = count[3].ToString();
                lbl2.Text = count[2].ToString();
                lbl1.Text = count[1].ToString();

                bar5.Style["width"] = GetPercent(count[5], total);
                bar4.Style["width"] = GetPercent(count[4], total);
                bar3.Style["width"] = GetPercent(count[3], total);
                bar2.Style["width"] = GetPercent(count[2], total);
                bar1.Style["width"] = GetPercent(count[1], total);
            }
        }

        string GetPercent(int value, int total)
        {
            if (total == 0) return "0%";
            return (value * 100 / total) + "%";
        }
    }
}
