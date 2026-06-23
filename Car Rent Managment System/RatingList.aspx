<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="RatingList.aspx.cs"
    Inherits="CarRentSystem.RatingList" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Ratings List</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background: #f2f6ff;
            font-family: 'Segoe UI', sans-serif;
        }
        .card-box {
            max-width: 900px;
            margin: 50px auto;
            background: #fff;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

<div class="card-box">

    <h3 class="text-center text-primary mb-4">⭐ Rating Overview</h3>

    <!-- OVERVIEW -->
    <div class="row mb-4">

        <div class="col-md-4 text-center">
            <h1 class="text-warning fw-bold">
                <asp:Label ID="lblAverage" runat="server" Text="0.0"></asp:Label>
            </h1>
            <div>out of 5 ⭐</div>
            <div class="text-muted">
                <asp:Label ID="lblTotal2" runat="server" Text="0"></asp:Label> total ratings
            </div>
        </div>

        <div class="col-md-8">

            <!-- 5 STAR -->
            <div class="d-flex align-items-center mb-2">
                ⭐⭐⭐⭐⭐
                <div class="progress flex-grow-1 mx-2">
                    <div id="bar5" runat="server" class="progress-bar bg-success" style="width:0%"></div>
                </div>
                <asp:Label ID="lbl5" runat="server" Text="0"></asp:Label>
            </div>

            <!-- 4 STAR -->
            <div class="d-flex align-items-center mb-2">
                ⭐⭐⭐⭐
                <div class="progress flex-grow-1 mx-2">
                    <div id="bar4" runat="server" class="progress-bar bg-primary" style="width:0%"></div>
                </div>
                <asp:Label ID="lbl4" runat="server" Text="0"></asp:Label>
            </div>

            <!-- 3 STAR -->
            <div class="d-flex align-items-center mb-2">
                ⭐⭐⭐
                <div class="progress flex-grow-1 mx-2">
                    <div id="bar3" runat="server" class="progress-bar bg-info" style="width:0%"></div>
                </div>
                <asp:Label ID="lbl3" runat="server" Text="0"></asp:Label>
            </div>

            <!-- 2 STAR -->
            <div class="d-flex align-items-center mb-2">
                ⭐⭐
                <div class="progress flex-grow-1 mx-2">
                    <div id="bar2" runat="server" class="progress-bar bg-warning" style="width:0%"></div>
                </div>
                <asp:Label ID="lbl2" runat="server" Text="0"></asp:Label>
            </div>

            <!-- 1 STAR -->
            <div class="d-flex align-items-center">
                ⭐
                <div class="progress flex-grow-1 mx-2">
                    <div id="bar1" runat="server" class="progress-bar bg-danger" style="width:0%"></div>
                </div>
                <asp:Label ID="lbl1" runat="server" Text="0"></asp:Label>
            </div>

        </div>
    </div>

    <hr />

    <!-- GRID -->
    <div class="mb-3 text-end">
        <strong>Total Ratings:</strong>
        <asp:Label ID="lblTotal" runat="server" CssClass="fw-bold text-success"></asp:Label>
    </div>

    <asp:GridView ID="gvRatings" runat="server"
        CssClass="table table-bordered table-hover text-center"
        AutoGenerateColumns="false">
        <Columns>
            <asp:BoundField DataField="ID" HeaderText="ID" />
            <asp:BoundField DataField="UserID" HeaderText="User ID" />
            <asp:BoundField DataField="RatingValue" HeaderText="Rating" />
            <asp:BoundField DataField="RatingDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" />
        </Columns>
    </asp:GridView>

    <div class="text-center mt-3">
        <asp:Button ID="btnBack" runat="server"
            Text="Back"
            CssClass="btn btn-outline-secondary"
            PostBackUrl="~/AdminHome.aspx" />
    </div>

</div>

</form>
</body>
</html>
