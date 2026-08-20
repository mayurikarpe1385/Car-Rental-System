<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    // =========================
    // CHECK CUSTOMER LOGIN
    // =========================

    if (session.getAttribute("customer_id") == null) {

        response.sendRedirect("Login.jsp");

        return;
    }


    // =========================
    // GET BOOKING DETAILS
    // =========================

    String bookingId =
            request.getParameter("booking_id");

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


    // =========================
    // VALIDATE IMPORTANT DATA
    // =========================

    if (bookingId == null ||
        bookingId.trim().isEmpty() ||
        total == null ||
        total.trim().isEmpty()) {

        response.setContentType("text/html;charset=UTF-8");

        out.println("<h2>Invalid booking details!</h2>");

        return;
    }
%>


<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        Payment | Car Rental System
    </title>


    <!-- Font Awesome -->

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">


    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }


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

            display: flex;

            align-items: center;

            gap: 9px;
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

            padding: 8px 4px;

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


        /* =========================
           PAYMENT SECTION
           ========================= */

        .payment-section {

            min-height: calc(100vh - 75px);

            display: flex;

            justify-content: center;

            align-items: center;

            padding: 50px 20px;
        }


        .payment-container {

            width: 100%;

            max-width: 650px;

            background: white;

            padding: 40px;

            border-radius: 16px;

            box-shadow:
                0 10px 30px rgba(15,23,42,0.12);
        }


        /* =========================
           TITLE
           ========================= */

        .payment-title {

            text-align: center;

            margin-bottom: 30px;
        }


        .payment-title i {

            font-size: 42px;

            color: #2563eb;

            margin-bottom: 12px;
        }


        .payment-title h1 {

            color: #0f172a;

            font-size: 30px;

            margin-bottom: 8px;
        }


        .payment-title p {

            color: #64748b;

            font-size: 14px;
        }


        /* =========================
           BOOKING SUMMARY
           ========================= */

        .summary {

            background: #f8fafc;

            padding: 20px;

            border-radius: 10px;

            margin-bottom: 25px;

            line-height: 1.9;
        }


        .summary p {

            border-bottom:
                1px solid #e2e8f0;

            padding: 5px 0;
        }


        .summary p:last-child {

            border-bottom: none;
        }


        .total {

            color: #2563eb;

            font-size: 22px;

            font-weight: bold;

            margin-top: 10px;
        }


        /* =========================
           PAYMENT INFORMATION
           ========================= */

        .payment-info {

            background: #eff6ff;

            border-left: 4px solid #38bdf8;

            padding: 16px;

            border-radius: 8px;

            margin-bottom: 20px;

            color: #475569;

            font-size: 14px;

            line-height: 1.6;
        }


        .payment-info strong {

            color: #0f172a;
        }


        /* =========================
           PAYMENT METHOD TITLE
           ========================= */

        .method-title {

            color: #0f172a;

            font-size: 16px;

            font-weight: bold;

            margin-bottom: 12px;
        }


        /* =========================
           PAYMENT OPTIONS
           ========================= */

        .payment-option {

            border: 1px solid #cbd5e1;

            border-radius: 10px;

            padding: 15px;

            margin-bottom: 12px;

            cursor: pointer;

            transition: 0.3s;

            background: white;
        }


        .payment-option:hover {

            border-color: #38bdf8;

            background: #f8fafc;

            transform: translateY(-1px);
        }


        .payment-option label {

            display: flex;

            align-items: center;

            gap: 12px;

            cursor: pointer;

            color: #334155;

            font-weight: bold;

            width: 100%;
        }


        .payment-option input {

            width: 18px;

            height: 18px;

            accent-color: #2563eb;

            cursor: pointer;
        }


        .payment-option i {

            color: #2563eb;

            font-size: 20px;

            width: 25px;

            text-align: center;
        }


        /* =========================
           SELECTED OPTION
           ========================= */

        .payment-option:has(input:checked) {

            border-color: #38bdf8;

            background: #eff6ff;

            box-shadow:
                0 0 0 2px rgba(56,189,248,0.12);
        }


        /* =========================
           PAYMENT STATUS
           ========================= */

        .payment-status {

            display: flex;

            align-items: center;

            gap: 12px;

            padding: 15px;

            border: 1px solid #cbd5e1;

            border-radius: 10px;

            margin-top: 20px;

            margin-bottom: 20px;

            background: white;
        }


        .payment-status i {

            color: #15803d;

            font-size: 22px;
        }


        .payment-status span {

            color: #334155;

            font-size: 14px;

            font-weight: bold;
        }


        /* =========================
           PAY BUTTON
           ========================= */

        .pay-btn {

            width: 100%;

            border: none;

            background: #38bdf8;

            color: #0f172a;

            padding: 14px;

            border-radius: 30px;

            font-size: 16px;

            font-weight: bold;

            cursor: pointer;

            margin-top: 5px;

            transition: 0.3s;
        }


        .pay-btn:hover {

            background: #0ea5e9;

            color: white;

            transform: translateY(-2px);
        }


        .pay-btn:active {

            transform: scale(0.98);
        }


        /* =========================
           BACK LINK
           ========================= */

        .back-link {

            display: block;

            text-align: center;

            margin-top: 18px;

            color: #2563eb;

            text-decoration: none;

            font-size: 14px;
        }


        .back-link:hover {

            text-decoration: underline;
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


            .payment-container {

                padding: 25px;
            }


            .payment-title h1 {

                font-size: 26px;
            }

        }

    </style>

</head>


<body>


<!-- =========================
     NAVBAR
     ========================= -->

<nav class="navbar">


    <div class="logo">

        <i class="fa-solid fa-car-side"></i>

        Car Rental System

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



<!-- =========================
     PAYMENT SECTION
     ========================= -->

<section class="payment-section">


    <div class="payment-container">


        <!-- =========================
             TITLE
             ========================= -->

        <div class="payment-title">

            <i class="fa-solid fa-credit-card"></i>

            <h1>
                Complete Payment
            </h1>

            <p>
                Confirm your payment for this car booking.
            </p>

        </div>



        <!-- =========================
             BOOKING SUMMARY
             ========================= -->

        <div class="summary">


            <p>
                <b>Booking ID:</b>
                <%= bookingId %>
            </p>


            <p>
                <b>Customer:</b>
                <%= customerName %>
            </p>


            <p>
                <b>Car:</b>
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

                Amount to Pay:

                ₹<%= total %>

            </p>


        </div>



        <!-- =========================
             PAYMENT INFORMATION
             ========================= -->

        <div class="payment-info">

            <strong>
                Payment Information
            </strong>

            <br>

            Select your preferred payment method
            and click the payment button below.

        </div>



        <!-- =========================
             PAYMENT FORM
             ========================= -->

        <form action="PaymentServlet"
              method="post">


            <!-- BOOKING ID -->

            <input type="hidden"
                   name="booking_id"
                   value="<%= bookingId %>">


            <!-- AMOUNT -->

            <input type="hidden"
                   name="amount"
                   value="<%= total %>">


            <!-- =========================
                 PAYMENT METHOD
                 ========================= -->

            <div class="method-title">

                Select Payment Method

            </div>


            <!-- UPI -->

            <div class="payment-option">

                <label>

                    <input type="radio"
                           name="payment_method"
                           value="UPI"
                           required>

                    <i class="fa-solid fa-mobile-screen-button"></i>

                    <span>
                        UPI Payment
                    </span>

                </label>

            </div>


            <!-- CASH -->

            <div class="payment-option">

                <label>

                    <input type="radio"
                           name="payment_method"
                           value="Cash">

                    <i class="fa-solid fa-money-bill"></i>

                    <span>
                        Cash Payment
                    </span>

                </label>

            </div>


            <!-- CARD -->

            <div class="payment-option">

                <label>

                    <input type="radio"
                           name="payment_method"
                           value="Card">

                    <i class="fa-solid fa-credit-card"></i>

                    <span>
                        Card Payment
                    </span>

                </label>

            </div>



            <!-- =========================
                 PAYMENT STATUS
                 ========================= -->

            <div class="payment-status">

                <i class="fa-solid fa-circle-check"></i>

                <span>
                    Payment status will be marked as Paid after submission.
                </span>

            </div>



            <!-- =========================
                 PAY BUTTON
                 ========================= -->

            <button type="submit"
                    class="pay-btn">

                <i class="fa-solid fa-lock"></i>

                Pay ₹<%= total %>

            </button>


        </form>



        <!-- BACK -->

        <a href="CarServlet"
           class="back-link">

            ← Back to Cars

        </a>


    </div>

</section>



<!-- =========================
     FOOTER
     ========================= -->

<footer>

    ©️ 2026 Car Rental System | All Rights Reserved

</footer>


</body>

</html>