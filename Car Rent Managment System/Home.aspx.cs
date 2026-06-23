using System;
using System.Web;

namespace CarRentSystem
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void BtnSearch_Click(object sender, EventArgs e)
        {
            string d = txtDate.Text.Trim();
            string t = txtTime.Text.Trim();
            // redirect to CarList with query
            Response.Redirect($"CarList.aspx?date={HttpUtility.UrlEncode(d)}&time={HttpUtility.UrlEncode(t)}");
        }
    }
}
