<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminFeedback.aspx.cs" Inherits="CarRentSystem.AdminFeedback" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <title>All Feedback - Admin | Car Rent System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background: #f3f6fa;
            font-family: 'Segoe UI', sans-serif;
        }

        /* Card style container */
        .page-card {
            margin-top: 40px;
            background: #ffffff;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
        }

        h2 {
            color: #0d6efd;
            font-weight: 700;
            text-align: center;
            margin-bottom: 30px;
        }

        /* Table Styling */
        .table {
            background-color: #e7f0ff;
            border-radius: 12px;
            overflow: hidden;
        }

        .table th {
            background-color: #0d6efd;
            color: white;
            text-align: center;
        }

        .table td {
            background-color: #e7f0ff;
            vertical-align: middle;
        }

        .table tr:nth-child(even) td {
            background-color: #d6e4ff;
        }

        .btn-back {
            margin-top: 20px;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        
           
           
            
      

        <!-- Content -->
        <div class="container">
            <div class="page-card">

                <h2>📝 All Customer Feedback</h2>

                <asp:Label ID="lblMsg" runat="server"
                    CssClass="fw-bold d-block text-center mb-3 text-danger"></asp:Label>

                <asp:GridView ID="GridView1" runat="server"
                    CssClass="table table-bordered table-hover text-center"
                    AutoGenerateColumns="False"
                    EmptyDataText="No feedback available.">

                    <Columns>
                        <asp:BoundField DataField="FeedbackID" HeaderText="Feedback ID" />
                        <asp:BoundField DataField="UserDisplayName" HeaderText="User Name" />
                        <asp:BoundField DataField="Message" HeaderText="Feedback Message" />
                        <asp:BoundField DataField="Date" HeaderText="Date Submitted"
                            DataFormatString="{0:dd-MM-yyyy HH:mm}" />
                    </Columns>
                </asp:GridView>

                <div class="text-center btn-back">
                    <asp:Button ID="btnBack" runat="server" Text="⬅ Back to Dashboard"
                        CssClass="btn btn-outline-primary"
                        OnClick="btnBack_Click" />
                </div>

            </div>
        </div>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
