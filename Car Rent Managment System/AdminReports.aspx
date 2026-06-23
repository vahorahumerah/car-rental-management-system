<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AdminReports.aspx.cs" Inherits="AdminReports" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Earnings Report</title>
    <style>
        body { font-family:Segoe UI; background:#f2f2f2; }
        .box { padding:15px; margin:10px 0; border-radius:8px; font-size:18px; }
        .blue { background:#d8e8ff; }
        .gray { background:#e5e5e5; }
        .green { background:#d9f2e6; }
        .yellow { background:#fff4cc; }
        .sky { background:#ccf2ff; }
        table { width:100%; border-collapse:collapse; margin-top:10px; }
        th,td { border:1px solid #999; padding:8px; text-align:left; }
        th { background:#ddd; }
    </style>
</head>
<body>
    <form id="form1" runat="server">

        <h1>📊 Earnings Report</h1>

        <!-- TODAY -->
        <div class="box blue">
            <b>Today Earnings:</b> ₹ <asp:Label ID="lblTodayEarning" runat="server" /> <br />
            <b>Today Bookings:</b> <asp:Label ID="lblTodayCount" runat="server" />
        </div>

        <!-- YESTERDAY -->
        <div class="box gray">
            <b>Yesterday Earnings:</b> ₹ <asp:Label ID="lblYesterdayEarning" runat="server" /> <br />
            <b>Yesterday Bookings:</b> <asp:Label ID="lblYesterdayCount" runat="server" />
        </div>

        <!-- WEEK -->
        <div class="box green">
            <b>This Week Earnings:</b> ₹ <asp:Label ID="lblWeekEarning" runat="server" /> <br />
            <b>This Week Bookings:</b> <asp:Label ID="lblWeekCount" runat="server" />
        </div>

        <!-- MONTH -->
        <div class="box yellow">
            <b>This Month Earnings:</b> ₹ <asp:Label ID="lblMonthEarning" runat="server" /> <br />
            <b>This Month Bookings:</b> <asp:Label ID="lblMonthCount" runat="server" />
        </div>

        <!-- YEAR -->
        <div class="box sky">
            <b>This Year Earnings:</b> ₹ <asp:Label ID="lblYearEarning" runat="server" /> <br />
            <b>This Year Bookings:</b> <asp:Label ID="lblYearCount" runat="server" />
        </div>

        <!-- TOTAL -->
        <div class="box sky">
            <b>Total Earnings:</b> ₹ <asp:Label ID="lblTotalEarning" runat="server" /> <br />
            <b>Total Bookings:</b> <asp:Label ID="lblTotalCount" runat="server" />
        </div>


        <!-- MONTH-WISE -->
        <h2>📅 Month-wise Report (Current Year)</h2>

        <asp:Repeater ID="rptMonthly" runat="server">
            <HeaderTemplate>
                <table>
                    <tr>
                        <th>Month</th>
                        <th>Earning (₹)</th>
                        <th>Bookings</th>
                    </tr>
            </HeaderTemplate>

            <ItemTemplate>
                <tr>
                    <td><%# Eval("MonthName") %></td>
                    <td><%# Eval("Earning") %></td>
                    <td><%# Eval("Cnt") %></td>
                </tr>
            </ItemTemplate>

            <FooterTemplate>
                </table>
            </FooterTemplate>
        </asp:Repeater>


        <!-- YEAR-WISE -->
        <h2>📆 Year-wise Report (Last 10 Years)</h2>

        <asp:Repeater ID="rptYearly" runat="server">
            <HeaderTemplate>
                <table>
                    <tr>
                        <th>Year</th>
                        <th>Earning (₹)</th>
                        <th>Bookings</th>
                    </tr>
            </HeaderTemplate>

            <ItemTemplate>
                <tr>
                    <td><%# Eval("YearNo") %></td>
                    <td><%# Eval("Earning") %></td>
                    <td><%# Eval("Cnt") %></td>
                </tr>
            </ItemTemplate>

            <FooterTemplate>
                </table>
            </FooterTemplate>
        </asp:Repeater>

    </form>
</body>
</html>
