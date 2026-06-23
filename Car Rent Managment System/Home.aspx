<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="CarRentSystem.Home" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>CarRent - Home</title>
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
  <style>
    body, html { height:100%; margin:0; }

    .hero {
        background-image: url('https://images.unsplash.com/photo-1503376780353-7e6692767b70');
        background-size: cover;
        background-position: center;
        height: 100vh;
        display:flex;
        align-items:center;
    }

    .hero-overlay { 
        background: rgba(0,0,0,0.55); 
        width:100%; 
        padding:60px 0; 
    }

    .card-blur { 
        background: rgba(255,255,255,0.95); 
        border-radius:12px; 
        padding:20px; 
        box-shadow:0 6px 18px rgba(0,0,0,0.2); 
    }
</style>

</head>
<body>
    <form id="form1" runat="server">
        <div class="hero">
            <div class="hero-overlay">
                <div class="container">
                    <div class="row">
                        <div class="col-md-6">
                            <h1 class="text-white display-5">Smart & Easy Car Rental</h1>
                            <p class="text-white lead">Book cars instantly. Drivers assigned. Manage everything from a single dashboard.</p>
                            <p>
                                <a class="btn btn-primary btn-lg me-2" href="Login.aspx">Login</a>
                                <a class="btn btn-outline-light btn-lg" href="CarList.aspx">Explore Cars</a>
                            </p>
                        </div>
                        <div class="col-md-4 offset-md-1">
                            <div class="card-blur">
                                <h5>Quick Search</h5>
                                <div class="mb-2"><asp:TextBox ID="txtDate" runat="server" CssClass="form-control" TextMode="Date" /></div>
                                <div class="mb-2"><asp:TextBox ID="txtTime" runat="server" CssClass="form-control" TextMode="Time" /></div>
<%--                            
    <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-success w-100" Text="Find Cars" OnClick="BtnSearch_Click" />--%>
                    <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-primary w-100 mt-2" Text="Find Car" OnClick="BtnSearch_Click" />
        </div>
                        </div>
                    </div>
                    <div class="mt-4 text-white">
                        <small>Free cancellation up to 24 hours. Secure payments.</small>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
