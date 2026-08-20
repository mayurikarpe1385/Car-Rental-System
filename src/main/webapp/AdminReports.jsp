<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    // =========================
    // CHECK ADMIN LOGIN
    // =========================

    if (session.getAttribute("admin_id") == null) {

        response.sendRedirect("AdminLogin.jsp");

        return;
    }


    // =========================
    // GET REPORT DATA
    // =========================

    Integer totalBookings =
        (Integer) request.getAttribute("totalBookings");

    Integer activeBookings =
        (Integer) request.getAttribute("activeBookings");

    Integer cancelledBookings =
        (Integer) request.getAttribute("cancelledBookings");

    Double totalRevenue =
        (Double) request.getAttribute("totalRevenue");

    Integer totalPayments =
        (Integer) request.getAttribute("totalPayments");

    Integer paidPayments =
        (Integer) request.getAttribute("paidPayments");

    Integer pendingPayments =
        (Integer) request.getAttribute("pendingPayments");

    Integer totalCars =
        (Integer) request.getAttribute("totalCars");


    if (totalBookings == null) totalBookings = 0;

    if (activeBookings == null) activeBookings = 0;

    if (cancelledBookings == null) cancelledBookings = 0;

    if (totalRevenue == null) totalRevenue = 0.0;

    if (totalPayments == null) totalPayments = 0;

    if (paidPayments == null) paidPayments = 0;

    if (pendingPayments == null) pendingPayments = 0;

    if (totalCars == null) totalCars = 0;
%>


<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        Reports | Admin
    </title>


    <style>

        /* =========================
           RESET
           ========================= */

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }


        /* =========================
           BODY
           ========================= */

        body {

            font-family: Arial, sans-serif;

            background: #f1f5f9;

            color: #1e293b;

            min-height: 100vh;
        }


        /* =========================
           NAVBAR
           ========================= */

        .navbar {

            background: #0f172a;

            padding: 18px 60px;

            display: flex;

            justify-content: space-between;

            align-items: center;

            box-shadow:
                0 3px 12px rgba(0,0,0,0.20);

            position: sticky;

            top: 0;

            z-index: 1000;
        }


        .logo {

            color: #38bdf8;

            font-size: 25px;

            font-weight: bold;

            white-space: nowrap;
        }


        .nav-links {

            display: flex;

            align-items: center;

            gap: 28px;
        }


        .nav-links a {

            position: relative;

            color: white;

            text-decoration: none;

            font-size: 15px;

            padding: 9px 4px;

            transition: 0.3s;
        }


        .nav-links a::after {

            content: "";

            position: absolute;

            left: 0;

            bottom: 2px;

            width: 0;

            height: 2px;

            background: #38bdf8;

            transition: width 0.3s;
        }


        .nav-links a:hover {

            color: #38bdf8;
        }


        .nav-links a:hover::after {

            width: 100%;
        }


        .nav-links a.active {

            color: #38bdf8;

            font-weight: bold;
        }


        .nav-links a.active::after {

            width: 100%;
        }


        /* =========================
           MAIN
           ========================= */

        .container {

            max-width: 1200px;

            margin: 45px auto;

            padding: 20px;
        }


        /* =========================
           TITLE
           ========================= */

        .title {

            text-align: center;

            margin-bottom: 40px;
        }


        .title-icon {

            font-size: 45px;

            margin-bottom: 10px;
        }


        .title h1 {

            color: #0f172a;

            font-size: 32px;

            margin-bottom: 8px;
        }


        .title p {

            color: #64748b;

            font-size: 14px;
        }


        /* =========================
           REPORT GRID
           ========================= */

        .report-grid {

            display: grid;

            grid-template-columns:
                repeat(4, 1fr);

            gap: 22px;
        }


        /* =========================
           REPORT CARD
           ========================= */

        .report-card {

            background: white;

            padding: 28px 20px;

            border-radius: 15px;

            text-align: center;

            box-shadow:
                0 8px 25px rgba(15,23,42,0.10);

            transition: 0.3s;
        }


        .report-card:hover {

            transform: translateY(-5px);

            box-shadow:
                0 12px 30px rgba(15,23,42,0.15);
        }


        .report-icon {

            font-size: 38px;

            margin-bottom: 12px;
        }


        .report-card h2 {

            color: #64748b;

            font-size: 15px;

            margin-bottom: 12px;
        }


        .report-value {

            color: #2563eb;

            font-size: 30px;

            font-weight: bold;
        }


        /* =========================
           REVENUE
           ========================= */

        .revenue-card {

            grid-column:
                span 2;
        }


        .revenue-value {

            color: #15803d;

            font-size: 32px;

            font-weight: bold;
        }


        /* =========================
           SECTION
           ========================= */

        .section-title {

            text-align: center;

            margin-top: 50px;

            margin-bottom: 25px;
        }


        .section-title h2 {

            color: #0f172a;

            font-size: 25px;

            margin-bottom: 7px;
        }


        .section-title p {

            color: #64748b;

            font-size: 14px;
        }


        /* =========================
           SUMMARY BOX
           ========================= */

        .summary-box {

            background: white;

            padding: 25px;

            border-radius: 15px;

            box-shadow:
                0 8px 25px rgba(15,23,42,0.10);
        }


        .summary-row {

            display: flex;

            justify-content: space-between;

            align-items: center;

            padding: 16px;

            border-bottom:
                1px solid #e2e8f0;
        }


        .summary-row:last-child {

            border-bottom: none;
        }


        .summary-label {

            color: #475569;

            font-weight: bold;
        }


        .summary-number {

            color: #2563eb;

            font-weight: bold;

            font-size: 16px;
        }


        .green {

            color: #15803d;
        }


        .red {

            color: #dc2626;
        }


        .yellow {

            color: #b45309;
        }


        /* =========================
           BACK BUTTON
           ========================= */

        .back-section {

            text-align: center;

            margin-top: 35px;
        }


        .back-btn {

            display: inline-block;

            padding: 11px 25px;

            background: #38bdf8;

            color: #0f172a;

            text-decoration: none;

            border-radius: 25px;

            font-weight: bold;

            transition: 0.3s;
        }


        .back-btn:hover {

            background: #0ea5e9;

            color: white;

            transform: translateY(-2px);
        }


        /* =========================
           FOOTER
           ========================= */

        footer {

            background: #0f172a;

            color: #cbd5e1;

            text-align: center;

            padding: 25px;

            margin-top: 80px;

            font-size: 13px;
        }


        /* =========================
           RESPONSIVE
           ========================= */

        @media(max-width: 900px) {

            .report-grid {

                grid-template-columns:
                    repeat(2, 1fr);
            }

            .revenue-card {

                grid-column:
                    span 2;
            }
        }


        @media(max-width: 600px) {

            .navbar {

                padding: 18px 25px;

                flex-direction: column;

                gap: 15px;
            }


            .nav-links {

                gap: 15px;

                flex-wrap: wrap;

                justify-content: center;
            }


            .container {

                padding: 15px;
            }


            .report-grid {

                grid-template-columns: 1fr;
            }


            .revenue-card {

                grid-column:
                    span 1;
            }

        }

    </style>

</head>


<body>


<!-- =================================================
     NAVBAR
     ================================================= -->

<nav class="navbar">


    <div class="logo">

        🚗 Car Rental System

    </div>


    <div class="nav-links">


        <a href="AdminStatsServlet">

            Dashboard

        </a>


        <a href="AdminCarsServlet">

            Cars

        </a>


        <a href="AdminBookingsServlet">

            Bookings

        </a>


        <a href="AdminCustomersServlet">

            Customers

        </a>


        <a href="AdminPaymentServlet">

            Payments

        </a>


        <!-- ACTIVE -->

        <a href="AdminReportsServlet"
           class="active">

            Reports

        </a>


        <a href="LogoutServlet">

            Logout

        </a>

    </div>

</nav>



<!-- =================================================
     MAIN
     ================================================= -->

<div class="container">


    <!-- TITLE -->

    <div class="title">


        <div class="title-icon">

            📊

        </div>


        <h1>

            Rental Reports

        </h1>


        <p>

            View booking, payment and rental performance reports.

        </p>

    </div>



    <!-- =================================================
         REPORT CARDS
         ================================================= -->

    <div class="report-grid">


        <!-- TOTAL BOOKINGS -->

        <div class="report-card">

            <div class="report-icon">

                📋

            </div>

            <h2>
                Total Bookings
            </h2>

            <div class="report-value">

                <%= totalBookings %>

            </div>

        </div>



        <!-- ACTIVE BOOKINGS -->

        <div class="report-card">

            <div class="report-icon">

                ✅

            </div>

            <h2>
                Active Bookings
            </h2>

            <div class="report-value">

                <%= activeBookings %>

            </div>

        </div>



        <!-- CANCELLED -->

        <div class="report-card">

            <div class="report-icon">

                ❌

            </div>

            <h2>
                Cancelled Bookings
            </h2>

            <div class="report-value">

                <%= cancelledBookings %>

            </div>

        </div>



        <!-- TOTAL CARS -->

        <div class="report-card">

            <div class="report-icon">

                🚗

            </div>

            <h2>
                Total Cars
            </h2>

            <div class="report-value">

                <%= totalCars %>

            </div>

        </div>



        <!-- TOTAL REVENUE -->

        <div class="report-card revenue-card">

            <div class="report-icon">

                💰

            </div>

            <h2>
                Total Rental Revenue
            </h2>

            <div class="revenue-value">

                ₹<%= totalRevenue %>

            </div>

        </div>



        <!-- TOTAL PAYMENTS -->

        <div class="report-card">

            <div class="report-icon">

                💳

            </div>

            <h2>
                Total Payments
            </h2>

            <div class="report-value">

                <%= totalPayments %>

            </div>

        </div>



    </div>



    <!-- =================================================
         PAYMENT SUMMARY
         ================================================= -->

    <div class="section-title">

        <h2>

            Payment Summary

        </h2>

        <p>

            Overview of customer payment transactions.

        </p>

    </div>



    <div class="summary-box">


        <!-- PAID -->

        <div class="summary-row">

            <span class="summary-label">

                Paid Payments

            </span>

            <span class="summary-number green">

                <%= paidPayments %>

            </span>

        </div>


        <!-- PENDING -->

        <div class="summary-row">

            <span class="summary-label">

                Pending Payments

            </span>

            <span class="summary-number yellow">

                <%= pendingPayments %>

            </span>

        </div>


        <!-- CANCELLED -->

        <div class="summary-row">

            <span class="summary-label">

                Cancelled Bookings

            </span>

            <span class="summary-number red">

                <%= cancelledBookings %>

            </span>

        </div>


        <!-- ACTIVE -->

        <div class="summary-row">

            <span class="summary-label">

                Active Bookings

            </span>

            <span class="summary-number green">

                <%= activeBookings %>

            </span>

        </div>


    </div>



    <!-- =================================================
         BACK BUTTON
         ================================================= -->

    <div class="back-section">

        <a href="AdminStatsServlet"
           class="back-btn">

            ← Back to Dashboard

        </a>

    </div>


</div>



<!-- =================================================
     FOOTER
     ================================================= -->

<footer>

    ©️ 2026 Car Rental System | Admin Panel

</footer>


</body>

</html>