<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Rating.aspx.cs" Inherits="CarRentSystem.Rating" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Rate Ride</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />

    <style>
        body {
            background: #f2f6ff;   /* SAME AS DASHBOARD */
            font-family: 'Segoe UI', sans-serif;
        }

        .rating-card {
            max-width: 420px;
            margin: 90px auto;
            padding: 25px;
            background: #fff;
            border-radius: 14px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.12);
        }

        .rating-title {
            font-weight: 600;
            color: #0d6efd;
        }

        .car-icon {
            font-size: 40px;
            cursor: pointer;
            margin: 6px;
            transition: 0.2s;
        }

        .car-icon:hover {
            transform: scale(1.15);
        }

        .car-filled {
            color: #0d6efd;
        }

        .car-empty {
            color: #cfd8dc;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <div class="rating-card text-center">

        <h4 class="rating-title mb-3">Rate Your Ride</h4>

        <asp:HiddenField ID="hfRating" runat="server" />

        <!-- Rating Icons -->
        <div>
            <i class="bi bi-car-front-fill car-icon car-empty" data-value="1"></i>
            <i class="bi bi-car-front-fill car-icon car-empty" data-value="2"></i>
            <i class="bi bi-car-front-fill car-icon car-empty" data-value="3"></i>
            <i class="bi bi-car-front-fill car-icon car-empty" data-value="4"></i>
            <i class="bi bi-car-front-fill car-icon car-empty" data-value="5"></i>
        </div>

        <small id="ratingOutput" class="text-muted d-block mt-2"></small>

        <!-- Buttons -->
        <asp:Button ID="btnSubmit"
            runat="server"
            Text="Submit Rating"
            CssClass="btn btn-primary w-100 mt-3"
            OnClick="btnSubmit_Click" />

        <asp:Button ID="btnBack"
            runat="server"
            Text="Back"
            CssClass="btn btn-outline-secondary w-100 mt-2"
            CausesValidation="false"
            PostBackUrl="~/CustomerHome.aspx" />

        <asp:Label ID="lblMessage" runat="server"
            CssClass="d-block mt-3 fw-semibold text-success"></asp:Label>

    </div>

</form>

<script>
    const cars = document.querySelectorAll(".car-icon");
    const ratingOutput = document.getElementById("ratingOutput");
    const hfRating = document.getElementById("<%= hfRating.ClientID %>");

    cars.forEach(car => {
        car.addEventListener("click", function () {
            const rating = this.getAttribute("data-value");
            hfRating.value = rating;

            cars.forEach(c => {
                if (c.getAttribute("data-value") <= rating) {
                    c.classList.add("car-filled");
                    c.classList.remove("car-empty");
                } else {
                    c.classList.add("car-empty");
                    c.classList.remove("car-filled");
                }
            });

            ratingOutput.innerHTML = "You rated " + rating + " / 5";
        });
    });
</script>

</body>
</html>
