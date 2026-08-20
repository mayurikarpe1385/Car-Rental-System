<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        About Us | Car Rental System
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

            gap: 30px;
        }


        .nav-links a {

            position: relative;

            color: white;

            text-decoration: none;

            font-size: 15px;

            padding: 9px 4px;

            transition: 0.3s;
        }


        /* =========================
           NAVBAR UNDERLINE
           ========================= */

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


        /* ACTIVE */

        .nav-links a.active {

            color: #38bdf8;

            font-weight: bold;
        }


        .nav-links a.active::after {

            width: 100%;
        }


        /* =========================
           ABOUT SECTION
           ========================= */

        .about-section {

            padding: 55px 20px 70px;

            min-height: calc(100vh - 75px);
        }


        .container {

            max-width: 1100px;

            margin: auto;
        }


        /* =========================
           PAGE TITLE
           ========================= */

        .page-title {

            text-align: center;

            margin-bottom: 40px;
        }


        .page-title-icon {

            width: 75px;

            height: 75px;

            margin: 0 auto 15px;

            background: #e0f2fe;

            border-radius: 50%;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 38px;

            box-shadow:
                0 5px 15px rgba(15,23,42,0.08);
        }


        .page-title h1 {

            color: #0f172a;

            font-size: 34px;

            margin-bottom: 10px;
        }


        .page-title p {

            color: #64748b;

            font-size: 15px;
        }


        /* =========================
           INTRO CARD
           ========================= */

        .intro-card {

            background: white;

            border-radius: 16px;

            padding: 40px;

            box-shadow:
                0 10px 30px rgba(15,23,42,0.10);

            margin-bottom: 30px;

            display: grid;

            grid-template-columns: 1fr 1fr;

            gap: 40px;

            align-items: center;
        }


        .intro-content h2 {

            color: #0f172a;

            font-size: 27px;

            margin-bottom: 15px;
        }


        .intro-content h2 span {

            color: #2563eb;
        }


        .intro-content p {

            color: #64748b;

            font-size: 15px;

            line-height: 1.8;

            margin-bottom: 12px;
        }


        /* =========================
           INTRO VISUAL
           ========================= */

        .car-visual {

            min-height: 250px;

            background:
                linear-gradient(
                    135deg,
                    #0f172a,
                    #1e3a5f
                );

            border-radius: 15px;

            display: flex;

            align-items: center;

            justify-content: center;

            position: relative;

            overflow: hidden;
        }


        .car-visual::before {

            content: "";

            position: absolute;

            width: 220px;

            height: 220px;

            background: rgba(56,189,248,0.10);

            border-radius: 50%;

            top: -80px;

            right: -60px;
        }


        .car-visual::after {

            content: "";

            position: absolute;

            width: 160px;

            height: 160px;

            background: rgba(56,189,248,0.08);

            border-radius: 50%;

            bottom: -70px;

            left: -50px;
        }


        .car-icon {

            font-size: 95px;

            position: relative;

            z-index: 2;

            filter:
                drop-shadow(
                    0 8px 12px rgba(0,0,0,0.25)
                );
        }


        /* =========================
           SECTION HEADING
           ========================= */

        .section-heading {

            text-align: center;

            margin: 45px 0 25px;
        }


        .section-heading h2 {

            color: #0f172a;

            font-size: 27px;

            margin-bottom: 8px;
        }


        .section-heading p {

            color: #64748b;

            font-size: 14px;
        }


        /* =========================
           FEATURE CARDS
           ========================= */

        .feature-grid {

            display: grid;

            grid-template-columns:
                repeat(3, 1fr);

            gap: 22px;
        }


        .feature-card {

            background: white;

            padding: 30px 22px;

            border-radius: 15px;

            text-align: center;

            box-shadow:
                0 8px 25px rgba(15,23,42,0.10);

            transition: 0.3s;

            border-top:
                3px solid transparent;
        }


        .feature-card:hover {

            transform: translateY(-6px);

            border-top-color: #38bdf8;

            box-shadow:
                0 12px 30px rgba(15,23,42,0.15);
        }


        .feature-icon {

            width: 65px;

            height: 65px;

            margin: 0 auto 17px;

            background: #eff6ff;

            border-radius: 50%;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 30px;
        }


        .feature-card h3 {

            color: #0f172a;

            font-size: 18px;

            margin-bottom: 10px;
        }


        .feature-card p {

            color: #64748b;

            font-size: 13px;

            line-height: 1.7;
        }


        /* =========================
           WHY US
           ========================= */

        .why-card {

            background: white;

            padding: 35px;

            border-radius: 15px;

            box-shadow:
                0 8px 25px rgba(15,23,42,0.10);

            margin-top: 30px;
        }


        .why-grid {

            display: grid;

            grid-template-columns:
                repeat(2, 1fr);

            gap: 18px 35px;
        }


        .why-item {

            display: flex;

            align-items: flex-start;

            gap: 14px;

            padding: 12px 0;
        }


        .why-item-icon {

            width: 38px;

            height: 38px;

            flex-shrink: 0;

            background: #e0f2fe;

            color: #0369a1;

            border-radius: 8px;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 18px;
        }


        .why-item h3 {

            color: #334155;

            font-size: 15px;

            margin-bottom: 5px;
        }


        .why-item p {

            color: #64748b;

            font-size: 13px;

            line-height: 1.5;
        }


        /* =========================
           OBJECTIVE
           ========================= */

        .objective {

            margin-top: 30px;

            background: #eff6ff;

            border-left: 5px solid #38bdf8;

            border-radius: 10px;

            padding: 25px 28px;
        }


        .objective h2 {

            color: #0f172a;

            font-size: 22px;

            margin-bottom: 10px;
        }


        .objective p {

            color: #475569;

            font-size: 14px;

            line-height: 1.7;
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

            padding: 12px 27px;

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

            font-size: 13px;
        }


        /* =========================
           RESPONSIVE
           ========================= */

        @media(max-width: 850px) {

            .intro-card {

                grid-template-columns: 1fr;

            }


            .feature-grid {

                grid-template-columns:
                    repeat(2, 1fr);

            }


            .why-grid {

                grid-template-columns: 1fr;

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


            .about-section {

                padding: 40px 15px 50px;
            }


            .intro-card {

                padding: 25px;

            }


            .feature-grid {

                grid-template-columns: 1fr;

            }


            .page-title h1 {

                font-size: 28px;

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


        <a href="index.jsp">

            Home

        </a>


        <a href="About.jsp"
           class="active">

            About Us

        </a>


        <a href="CarServlet">

            Cars

        </a>


        <a href="BookingHistoryServlet">

            Booking History

        </a>


        <a href="Contact.jsp">

            Contact Us

        </a>


        <a href="LogoutServlet">

            Logout

        </a>

    </div>

</nav>



<!-- =================================================
     ABOUT SECTION
     ================================================= -->

<section class="about-section">


    <div class="container">


        <!-- =========================
             PAGE TITLE
             ========================= -->

        <div class="page-title">


            <div class="page-title-icon">

                🚘

            </div>


            <h1>

                About Our Car Rental System

            </h1>


            <p>

                A simple and reliable way to manage your car rental experience.

            </p>


        </div>



        <!-- =========================
             INTRODUCTION
             ========================= -->

        <div class="intro-card">


            <div class="intro-content">


                <h2>

                    Welcome to
                    <span>Car Rental System</span>

                </h2>


                <p>

                    Our Car Rental System is a web-based application
                    designed to make vehicle rental simple, organized
                    and convenient.

                </p>


                <p>

                    Customers can explore available cars, select
                    suitable rental dates, make bookings and manage
                    their rental information from one platform.

                </p>


                <p>

                    The system also provides an administrative panel
                    for managing cars, customers, bookings, payments
                    and rental reports.

                </p>


            </div>



            <div class="car-visual">

                <div class="car-icon">

                    🚗

                </div>

            </div>


        </div>



        <!-- =========================
             FEATURES
             ========================= -->

        <div class="section-heading">


            <h2>

                What We Provide

            </h2>


            <p>

                Everything needed for a smooth car rental process.

            </p>


        </div>



        <div class="feature-grid">


            <!-- CARD 1 -->

            <div class="feature-card">


                <div class="feature-icon">

                    🚘

                </div>


                <h3>

                    Wide Car Selection

                </h3>


                <p>

                    Browse different cars and choose a vehicle
                    according to your rental requirements.

                </p>


            </div>



            <!-- CARD 2 -->

            <div class="feature-card">


                <div class="feature-icon">

                    📅

                </div>


                <h3>

                    Easy Booking

                </h3>


                <p>

                    Select pickup and return dates and complete
                    your booking through a simple process.

                </p>


            </div>



            <!-- CARD 3 -->

            <div class="feature-card">


                <div class="feature-icon">

                    💳

                </div>


                <h3>

                    Payment Management

                </h3>


                <p>

                    Keep track of payment information and payment
                    status for your rental bookings.

                </p>


            </div>



            <!-- CARD 4 -->

            <div class="feature-card">


                <div class="feature-icon">

                    📋

                </div>


                <h3>

                    Booking History

                </h3>


                <p>

                    Customers can view their previous and current
                    booking information in one place.

                </p>


            </div>



            <!-- CARD 5 -->

            <div class="feature-card">


                <div class="feature-icon">

                    👨‍💼

                </div>


                <h3>

                    Admin Management

                </h3>


                <p>

                    Administrators can manage cars, customers,
                    bookings and payment records efficiently.

                </p>


            </div>



            <!-- CARD 6 -->

            <div class="feature-card">


                <div class="feature-icon">

                    📊

                </div>


                <h3>

                    Rental Reports

                </h3>


                <p>

                    View useful information about bookings,
                    payments, revenue and rental activity.

                </p>


            </div>


        </div>



        <!-- =========================
             WHY CHOOSE US
             ========================= -->

        <div class="section-heading">


            <h2>

                Why Choose Our System?

            </h2>


            <p>

                Designed to make rental management easier and more organized.

            </p>


        </div>



        <div class="why-card">


            <div class="why-grid">


                <div class="why-item">


                    <div class="why-item-icon">

                        ✓

                    </div>


                    <div>

                        <h3>

                            Simple to Use

                        </h3>


                        <p>

                            Easy navigation and straightforward
                            booking operations.

                        </p>

                    </div>


                </div>



                <div class="why-item">


                    <div class="why-item-icon">

                        🔒

                    </div>


                    <div>

                        <h3>

                            Secure Access

                        </h3>


                        <p>

                            Separate customer and administrator
                            access helps protect system information.

                        </p>

                    </div>


                </div>



                <div class="why-item">


                    <div class="why-item-icon">

                        ⚡

                    </div>


                    <div>

                        <h3>

                            Faster Management

                        </h3>


                        <p>

                            Reduces manual work involved in managing
                            rental records.

                        </p>

                    </div>


                </div>



                <div class="why-item">


                    <div class="why-item-icon">

                        📱

                    </div>


                    <div>

                        <h3>

                            Responsive Design

                        </h3>


                        <p>

                            The interface adapts to different screen
                            sizes for convenient access.

                        </p>

                    </div>


                </div>


            </div>


        </div>



        <!-- =========================
             OBJECTIVE
             ========================= -->

        <div class="objective">


            <h2>

                Our Objective

            </h2>


            <p>

                The main objective of the Car Rental System is to
                provide an efficient platform for managing vehicles,
                customers, bookings and payments while reducing
                manual work and improving the overall rental
                experience.

            </p>


        </div>



        <!-- =========================
             BACK BUTTON
             ========================= -->

        <div class="back-section">


            <a href="index.jsp"
               class="back-btn">

                ← Back to Home

            </a>


        </div>


    </div>

</section>



<!-- =================================================
     FOOTER
     ================================================= -->

<footer>

    ©️ 2026 Car Rental System | All Rights Reserved

</footer>


</body>

</html>