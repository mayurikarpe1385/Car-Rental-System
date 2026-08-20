<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    // Check login
    if (session.getAttribute("customer_id") == null) {
        response.sendRedirect("Login.jsp");
        return;
    }

    String carId =
            request.getParameter("car_id");

    String carName =
            request.getParameter("car_name");

    String carModel =
            request.getParameter("car_model");

    String carType =
            request.getParameter("car_type");

    String customerName =
            request.getParameter("name");

    String pickupDate =
            request.getParameter("pickup_date");

    String returnDate =
            request.getParameter("return_date");

    String total =
            request.getParameter("total");
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Booking Confirmation | Car Rental System</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f8fafc;
            color: #1e293b;
        }

        /* ================= NAVBAR ================= */

        .navbar {

            background: #0f172a;

            padding: 18px 60px;

            display: flex;

            justify-content: space-between;

            align-items: center;

            box-shadow:
                0 3px 12px rgba(0,0,0,0.2);
        }

        .logo {

            color: #38bdf8;

            font-size: 25px;

            font-weight: bold;
        }

        .nav-links {

            display: flex;

            gap: 30px;
        }

        .nav-links a {

            color: white;

            text-decoration: none;

            font-size: 15px;
        }

        .nav-links a:hover {

            color: #38bdf8;
        }

        /* ================= CONTAINER ================= */

        .container {

            width: 90%;

            max-width: 650px;

            margin: 60px auto;

            background: white;

            padding: 40px;

            border-radius: 16px;

            box-shadow:
                0 10px 30px rgba(15,23,42,0.12);

            text-align: center;
        }

        /* ================= SUCCESS ================= */

        .success {

            width: 70px;

            height: 70px;

            margin: auto;

            border-radius: 50%;

            background: #dcfce7;

            color: #16a34a;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 40px;

            font-weight: bold;
        }

        h1 {

            color: #0f172a;

            margin-top: 20px;

            margin-bottom: 10px;
        }

        .message {

            color: #64748b;

            font-size: 15px;
        }

        /* ================= DETAILS ================= */

        .details {

            text-align: left;

            margin-top: 30px;

            padding: 25px;

            background: #f8fafc;

            border-radius: 10px;

            line-height: 2;
        }

        .details p {

            border-bottom:
                1px solid #e2e8f0;

            padding: 3px 0;
        }

        .details p:last-child {

            border-bottom: none;
        }

        .total {

            font-size: 22px;

            color: #2563eb;

            font-weight: bold;

            margin-top: 10px;
        }

        /* ================= BUTTONS ================= */

        .buttons {

            margin-top: 30px;

            display: flex;

            justify-content: center;

            gap: 15px;

            flex-wrap: wrap;
        }

        .btn {

            display: inline-block;

            padding: 12px 24px;

            border-radius: 25px;

            text-decoration: none;

            font-weight: bold;

            font-size: 14px;

            transition: 0.3s;
        }

        .payment-btn {

            background: #38bdf8;

            color: #0f172a;

            box-shadow:
                0 6px 18px rgba(56,189,248,0.25);
        }

        .payment-btn:hover {

            background: #0ea5e9;

            color: white;

            transform: translateY(-2px);
        }

        .back-btn {

            background: #e2e8f0;

            color: #334155;
        }

        .back-btn:hover {

            background: #cbd5e1;
        }

        /* ================= FOOTER ================= */

        footer {

            background: #0f172a;

            color: #cbd5e1;

            text-align: center;

            padding: 25px;

            margin-top: 80px;
        }

        /* ================= RESPONSIVE ================= */

        @media(max-width: 600px) {

            .navbar {

                padding: 18px 25px;

                flex-direction: column;

                gap: 15px;
            }

            .container {

                padding: 25px;
            }

        }

    </style>

</head>

<body>

<!-- ================= NAVBAR ================= -->

<nav class="navbar">

    <div class="logo">
        🚗 Car Rental System
    </div>

    <div class="nav-links">

        <a href="CarServlet">
            Cars
        </a>

        <a href="BookingHistoryServlet">
            Booking History
        </a>

        <a href="LogoutServlet">
            Logout
        </a>

    </div>

</nav>


<!-- ================= CONFIRMATION ================= -->

<div class="container">

    <div class="success">
        ✓
    </div>

    <h1>
        Booking Confirmed!
    </h1>

    <p class="message">
        Your car booking has been successfully created.
    </p>


    <!-- ================= BOOKING DETAILS ================= -->

    <div class="details">

        <p>
            <b>Customer Name:</b>
            <%= customerName %>
        </p>

        <p>
            <b>Car ID:</b>
            <%= carId %>
        </p>

        <p>
            <b>Car Name:</b>
            <%= carName %>
        </p>

        <p>
            <b>Model:</b>
            <%= carModel %>
        </p>

        <p>
            <b>Car Type:</b>
            <%= carType %>
        </p>

        <p>
            <b>Pickup Date:</b>
            <%= pickupDate %>
        </p>

        <p>
            <b>Return Date:</b>
            <%= returnDate %>
        </p>

        <p class="total">
            Total Amount: ₹<%= total %>
        </p>

    </div>


    <!-- ================= BUTTONS ================= -->

    <div class="buttons">
<a href="Payment.jsp?car_id=<%= carId %>&car_name=<%= carName %>&car_model=<%= carModel %>&car_type=<%= carType %>&name=<%= customerName %>&pickup_date=<%= pickupDate %>&return_date=<%= returnDate %>&total=<%= total %>" class="btn payment-btn">
    Proceed to Payment →
</a>

        <a href="CarServlet"
           class="btn back-btn">

            ← Back to Cars

        </a>

    </div>

</div>


<!-- ================= FOOTER ================= -->

<footer>

    ©️ 2026 Car Rental System | All Rights Reserved

</footer>

</body>

</html>