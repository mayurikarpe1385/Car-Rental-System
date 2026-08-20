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
    // GET ADMIN USERNAME
    // =========================

    String adminUsername =
            String.valueOf(
                session.getAttribute("admin_username")
            );


    // =========================
    // GET DASHBOARD STATISTICS
    // =========================

    Object totalCarsObj =
            request.getAttribute("totalCars");

    Object availableCarsObj =
            request.getAttribute("availableCars");

    Object totalCustomersObj =
            request.getAttribute("totalCustomers");

    Object totalBookingsObj =
            request.getAttribute("totalBookings");

    Object totalRevenueObj =
            request.getAttribute("totalRevenue");


    int totalCars =
            totalCarsObj != null
            ? (Integer) totalCarsObj
            : 0;


    int availableCars =
            availableCarsObj != null
            ? (Integer) availableCarsObj
            : 0;


    int totalCustomers =
            totalCustomersObj != null
            ? (Integer) totalCustomersObj
            : 0;


    int totalBookings =
            totalBookingsObj != null
            ? (Integer) totalBookingsObj
            : 0;


    double totalRevenue =
            totalRevenueObj != null
            ? (Double) totalRevenueObj
            : 0.0;

%>


<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        Admin Dashboard | Car Rental System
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


        /* =========================
           LOGO
           ========================= */

        .logo {

            color: #38bdf8;

            font-size: 25px;

            font-weight: bold;

            white-space: nowrap;
        }


        /* =========================
           NAVIGATION
           ========================= */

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

            transition:
                color 0.3s ease;
        }


        /* =========================
           UNDERLINE
           ========================= */

        .nav-links a::after {

            content: "";

            position: absolute;

            left: 0;

            bottom: 2px;

            width: 0;

            height: 2px;

            background: #38bdf8;

            transition:
                width 0.3s ease;
        }


        /* =========================
           HOVER
           ========================= */

        .nav-links a:hover {

            color: #38bdf8;
        }


        .nav-links a:hover::after {

            width: 100%;
        }


        /* =========================
           ACTIVE LINK
           ========================= */

        .nav-links a.active {

            color: #38bdf8;

            font-weight: bold;
        }


        .nav-links a.active::after {

            width: 100%;
        }


        /* =========================
           DASHBOARD
           ========================= */

        .dashboard {

            max-width: 1200px;

            margin: 40px auto;

            padding: 20px;
        }


        /* =========================
           WELCOME
           ========================= */

        .welcome {

            text-align: center;

            margin-bottom: 35px;
        }


        .welcome h1 {

            color: #0f172a;

            font-size: 32px;

            margin-bottom: 10px;
        }


        .welcome p {

            color: #64748b;

            font-size: 15px;

            margin-bottom: 5px;
        }


        .welcome span {

            color: #2563eb;

            font-weight: bold;
        }


        /* =========================
           STATISTICS
           ========================= */

        .stats-container {

            display: grid;

            grid-template-columns:
                repeat(5, 1fr);

            gap: 18px;

            margin-bottom: 45px;
        }


        .stat-card {

            background: white;

            padding: 24px 15px;

            border-radius: 14px;

            text-align: center;

            box-shadow:
                0 8px 25px rgba(15,23,42,0.10);

            transition:
                transform 0.3s ease,
                box-shadow 0.3s ease;

            border-top: 3px solid transparent;
        }


        .stat-card:hover {

            transform: translateY(-6px);

            border-top-color: #38bdf8;

            box-shadow:
                0 12px 30px rgba(15,23,42,0.15);
        }


        .stat-icon {

            font-size: 32px;

            margin-bottom: 10px;
        }


        .stat-card h3 {

            color: #64748b;

            font-size: 14px;

            margin-bottom: 8px;
        }


        .stat-card p {

            color: #2563eb;

            font-size: 25px;

            font-weight: bold;
        }


        /* =========================
           SECTION TITLE
           ========================= */

        .section-title {

            text-align: center;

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
           MANAGEMENT CARDS
           ========================= */

        .cards {

            display: grid;

            grid-template-columns:
                repeat(3, 1fr);

            gap: 25px;
        }


        .card {

            background: white;

            padding: 30px 25px;

            border-radius: 15px;

            text-align: center;

            box-shadow:
                0 8px 25px rgba(15,23,42,0.10);

            transition:
                transform 0.3s ease,
                box-shadow 0.3s ease;

            border-top: 3px solid transparent;
        }


        .card:hover {

            transform: translateY(-6px);

            border-top-color: #38bdf8;

            box-shadow:
                0 12px 30px rgba(15,23,42,0.15);
        }


        .card-icon {

            font-size: 45px;

            margin-bottom: 18px;
        }


        .card h2 {

            color: #0f172a;

            font-size: 21px;

            margin-bottom: 10px;
        }


        .card p {

            color: #64748b;

            font-size: 14px;

            line-height: 1.6;

            margin-bottom: 20px;
        }


        /* =========================
           CARD BUTTON
           ========================= */

        .card-btn {

            display: inline-block;

            background: #38bdf8;

            color: #0f172a;

            padding: 11px 22px;

            border-radius: 25px;

            text-decoration: none;

            font-weight: bold;

            font-size: 14px;

            border: 2px solid #38bdf8;

            transition:
                background 0.3s ease,
                color 0.3s ease,
                transform 0.2s ease;
        }


        .card-btn:hover {

            background: #0f172a;

            color: white;

            border-color: #0f172a;

            transform: translateY(-2px);
        }


        .card-btn:active {

            transform: scale(0.96);
        }


        /* =========================
           FOOTER
           ========================= */

        footer {

            background: #0f172a;

            color: #cbd5e1;

            text-align: center;

            padding: 25px;

            margin-top: 70px;

            font-size: 13px;
        }


        /* =========================
           RESPONSIVE - 1000px
           ========================= */

        @media(max-width: 1000px) {

            .stats-container {

                grid-template-columns:
                    repeat(3, 1fr);
            }


            .cards {

                grid-template-columns:
                    repeat(2, 1fr);
            }
        }


        /* =========================
           RESPONSIVE - 700px
           ========================= */

        @media(max-width: 700px) {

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


            .stats-container {

                grid-template-columns:
                    repeat(2, 1fr);
            }


            .cards {

                grid-template-columns: 1fr;
            }


            .dashboard {

                padding: 15px;
            }
        }


        /* =========================
           RESPONSIVE - 450px
           ========================= */

        @media(max-width: 450px) {

            .logo {

                font-size: 21px;
            }


            .nav-links {

                gap: 10px;
            }


            .nav-links a {

                font-size: 13px;
            }


            .stats-container {

                grid-template-columns: 1fr;
            }


            .welcome h1 {

                font-size: 27px;
            }
        }

    </style>

</head>


<body>


<!-- =================================================
     NAVBAR
     ================================================= -->

<nav class="navbar">


    <!-- LOGO -->

    <div class="logo">

        🚗 Car Rental System

    </div>


    <!-- NAVIGATION -->

    <div class="nav-links">


        <!-- ACTIVE DASHBOARD -->

        <a href="AdminStatsServlet"
           class="active">

            Dashboard

        </a>


        <!-- CARS -->

        <a href="AdminCarsServlet">

            Cars

        </a>


        <!-- BOOKINGS -->

        <a href="AdminBookingsServlet">

            Bookings

        </a>


        <!-- CUSTOMERS -->

        <a href="AdminCustomersServlet">

            Customers

        </a>


        <!-- LOGOUT -->

        <a href="LogoutServlet">

            Logout

        </a>


    </div>

</nav>



<!-- =================================================
     DASHBOARD
     ================================================= -->

<div class="dashboard">


    <!-- =================================================
         WELCOME SECTION
         ================================================= -->

    <div class="welcome">


        <h1>

            Admin Dashboard

        </h1>


        <p>

            Welcome,

            <span>

                <%= adminUsername %>

            </span>

        </p>


        <p>

            Manage your Car Rental System from here.

        </p>


    </div>



    <!-- =================================================
         STATISTICS
         ================================================= -->

    <div class="stats-container">


        <!-- TOTAL CARS -->

        <div class="stat-card">

            <div class="stat-icon">

                🚗

            </div>

            <h3>

                Total Cars

            </h3>

            <p>

                <%= totalCars %>

            </p>

        </div>


        <!-- AVAILABLE CARS -->

        <div class="stat-card">

            <div class="stat-icon">

                ✅

            </div>

            <h3>

                Available Cars

            </h3>

            <p>

                <%= availableCars %>

            </p>

        </div>


        <!-- CUSTOMERS -->

        <div class="stat-card">

            <div class="stat-icon">

                👥

            </div>

            <h3>

                Total Customers

            </h3>

            <p>

                <%= totalCustomers %>

            </p>

        </div>


        <!-- BOOKINGS -->

        <div class="stat-card">

            <div class="stat-icon">

                📋

            </div>

            <h3>

                Total Bookings

            </h3>

            <p>

                <%= totalBookings %>

            </p>

        </div>


        <!-- REVENUE -->

        <div class="stat-card">

            <div class="stat-icon">

                💰

            </div>

            <h3>

                Total Revenue

            </h3>

            <p>

                ₹<%= totalRevenue %>

            </p>

        </div>


    </div>



    <!-- =================================================
         MANAGEMENT TITLE
         ================================================= -->

    <div class="section-title">


        <h2>

            Management

        </h2>


        <p>

            Manage your car rental system from the options below.

        </p>


    </div>



    <!-- =================================================
         MANAGEMENT CARDS
         ================================================= -->

    <div class="cards">


        <!-- CUSTOMERS -->

        <div class="card">


            <div class="card-icon">

                👥

            </div>


            <h2>

                Customers

            </h2>


            <p>

                View and manage registered customers.

            </p>


            <a href="AdminCustomersServlet"
               class="card-btn">

                View Customers

            </a>


        </div>



        <!-- CARS -->

        <div class="card">


            <div class="card-icon">

                🚗

            </div>


            <h2>

                Manage Cars

            </h2>


            <p>

                Add, update and manage rental cars.

            </p>


            <a href="AdminCarsServlet"
               class="card-btn">

                Manage Cars

            </a>


        </div>



        <!-- BOOKINGS -->

        <div class="card">


            <div class="card-icon">

                📋

            </div>


            <h2>

                Bookings

            </h2>


            <p>

                View and manage all customer bookings.

            </p>


            <a href="AdminBookingsServlet"
               class="card-btn">

                View Bookings

            </a>


        </div>



        <!-- PAYMENTS -->

        <div class="card">


            <div class="card-icon">

                💳

            </div>


            <h2>

                Payments

            </h2>


            <p>

                View payment records and transaction details.

            </p>


            <a href="AdminPaymentServlet"
               class="card-btn">

                View Payments

            </a>


        </div>



        <!-- REPORTS -->

        <div class="card">


            <div class="card-icon">

                📊

            </div>


            <h2>

                Reports

            </h2>


            <p>

                View rental and payment reports.

            </p>


            <a href="AdminReportsServlet"
               class="card-btn">

                View Reports

            </a>


        </div>



        <!-- LOGOUT -->

        <div class="card">


            <div class="card-icon">

                🚪

            </div>


            <h2>

                Logout

            </h2>


            <p>

                Securely logout from the admin account.

            </p>


            <a href="LogoutServlet"
               class="card-btn">

                Logout

            </a>


        </div>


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