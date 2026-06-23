using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class AdminReports : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["CarRentDB"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadReports();
        }
    }

    void LoadReports()
    {
        TodayReport();
        YesterdayReport();
        WeekReport();
        MonthReport();
        YearReport();
        TotalReport();
        MonthWiseReport();
        YearWiseReport();
    }

    // TODAY
    void TodayReport()
    {
        string q = @"SELECT ISNULL(SUM(TotalAmount),0) Earn, COUNT(*) Cnt 
                     FROM Bookings WHERE Status='Completed'
                     AND CAST(CreatedAt AS DATE)=CAST(GETDATE() AS DATE)";

        DataTable dt = GetDT(q);
        lblTodayEarning.Text = dt.Rows[0]["Earn"].ToString();
        lblTodayCount.Text = dt.Rows[0]["Cnt"].ToString();
    }

    // YESTERDAY
    void YesterdayReport()
    {
        string q = @"SELECT ISNULL(SUM(TotalAmount),0) Earn, COUNT(*) Cnt 
                     FROM Bookings WHERE Status='Completed'
                     AND CAST(CreatedAt AS DATE)=CAST(DATEADD(DAY,-1,GETDATE()) AS DATE)";

        DataTable dt = GetDT(q);
        lblYesterdayEarning.Text = dt.Rows[0]["Earn"].ToString();
        lblYesterdayCount.Text = dt.Rows[0]["Cnt"].ToString();
    }

    // WEEK
    void WeekReport()
    {
        string q = @"SELECT ISNULL(SUM(TotalAmount),0) Earn, COUNT(*) Cnt 
                     FROM Bookings WHERE Status='Completed'
                     AND YEAR(CreatedAt)=YEAR(GETDATE())
                     AND DATEPART(WEEK,CreatedAt)=DATEPART(WEEK,GETDATE())";

        DataTable dt = GetDT(q);
        lblWeekEarning.Text = dt.Rows[0]["Earn"].ToString();
        lblWeekCount.Text = dt.Rows[0]["Cnt"].ToString();
    }

    // MONTH
    void MonthReport()
    {
        string q = @"SELECT ISNULL(SUM(TotalAmount),0) Earn, COUNT(*) Cnt 
                     FROM Bookings WHERE Status='Completed'
                     AND YEAR(CreatedAt)=YEAR(GETDATE())
                     AND MONTH(CreatedAt)=MONTH(GETDATE())";

        DataTable dt = GetDT(q);
        lblMonthEarning.Text = dt.Rows[0]["Earn"].ToString();
        lblMonthCount.Text = dt.Rows[0]["Cnt"].ToString();
    }

    // YEAR
    void YearReport()
    {
        string q = @"SELECT ISNULL(SUM(TotalAmount),0) Earn, COUNT(*) Cnt 
                     FROM Bookings WHERE Status='Completed'
                     AND YEAR(CreatedAt)=YEAR(GETDATE())";

        DataTable dt = GetDT(q);
        lblYearEarning.Text = dt.Rows[0]["Earn"].ToString();
        lblYearCount.Text = dt.Rows[0]["Cnt"].ToString();
    }

    // TOTAL
    void TotalReport()
    {
        string q = @"SELECT ISNULL(SUM(TotalAmount),0) Earn, COUNT(*) Cnt 
                     FROM Bookings WHERE Status='Completed'";

        DataTable dt = GetDT(q);
        lblTotalEarning.Text = dt.Rows[0]["Earn"].ToString();
        lblTotalCount.Text = dt.Rows[0]["Cnt"].ToString();
    }

    // MONTH-WISE
    void MonthWiseReport()
    {
        string q = @"SELECT DATENAME(MONTH,CreatedAt) MonthName,
                            MONTH(CreatedAt) MonthNumber,
                            ISNULL(SUM(TotalAmount),0) Earning,
                            COUNT(*) Cnt
                     FROM Bookings
                     WHERE Status='Completed'
                     AND YEAR(CreatedAt)=YEAR(GETDATE())
                     GROUP BY DATENAME(MONTH,CreatedAt),MONTH(CreatedAt)
                     ORDER BY MonthNumber";

        rptMonthly.DataSource = GetDT(q);
        rptMonthly.DataBind();
    }

    // YEAR-WISE (LAST 10 YEARS)
    void YearWiseReport()
    {
        string q = @"SELECT YEAR(CreatedAt) YearNo,
                            ISNULL(SUM(TotalAmount),0) Earning,
                            COUNT(*) Cnt
                     FROM Bookings
                     WHERE Status='Completed'
                     GROUP BY YEAR(CreatedAt)
                     ORDER BY YearNo DESC";

        rptYearly.DataSource = GetDT(q);
        rptYearly.DataBind();
    }

    // Helper
    DataTable GetDT(string q)
    {
        SqlDataAdapter da = new SqlDataAdapter(q, con);
        DataTable dt = new DataTable();
        da.Fill(dt);
        return dt;
    }
}
