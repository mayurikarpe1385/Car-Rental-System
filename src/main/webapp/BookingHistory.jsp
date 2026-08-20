<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<%
    // =========================
    // CHECK CUSTOMER LOGIN
    // =========================

    if (session.getAttribute("customer_id") == null) {

        response.sendRedirect("Login.jsp");

        return;
    }


    // =========================
    // GET BOOKING DATA
    // =========================

    List<Map<String, Object>> bookings =
        (List<Map<String, Object>>)
        request.getAttribute("bookings");
%>


<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        Booking History | Car Rental System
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
        }


        .nav-links {

            display: flex;

            align-items: center;

            gap: 30px;
        }


        .nav-links a {

            color: white;

            text-decoration: none;

            font-size: 15px;

            padding: 8px 4px;

            position: relative;

            transition: 0.3s;
        }


        .nav-links a:hover {

            color: #38bdf8;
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


        .nav-links a:hover::after {

            width: 100%;
        }


        /* =========================
           MAIN CONTAINER
           ========================= */

        .container {

            max-width: 1250px;

            margin: 45px auto;

            padding: 20px;
        }


        /* =========================
           TITLE
           ========================= */

        .title {

            text-align: center;

            margin-bottom: 35px;
        }


        .title-icon {

            font-size: 42px;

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
           TABLE BOX
           ========================= */

        .table-box {

            background: white;

            padding: 20px;

            border-radius: 15px;

            box-shadow:
                0 8px 25px rgba(15,23,42,0.10);

            overflow-x: auto;
        }


        /* =========================
           TABLE
           ========================= */

        table {

            width: 100%;

            border-collapse: collapse;

            min-width: 1100px;
        }


        th {

            background: #0f172a;

            color: white;

            padding: 14px;

            text-align: left;

            white-space: nowrap;

            font-size: 13px;
        }


        td {

            padding: 14px;

            border-bottom:
                1px solid #e2e8f0;

            white-space: nowrap;

            font-size: 13px;
        }


        tr:hover {

            background: #f8fafc;
        }


        /* =========================
           BOOKING ID
           ========================= */

        .booking-id {

            color: #2563eb;

            font-weight: bold;
        }


        /* =========================
           CUSTOMER
           ========================= */

        .customer {

            font-weight: bold;

            color: #334155;
        }


        /* =========================
           AMOUNT
           ========================= */

        .amount {

            color: #2563eb;

            font-weight: bold;
        }


        /* =========================
           BOOKED
           ========================= */

        .booked {

            background: #dcfce7;

            color: #15803d;

            padding: 6px 12px;

            border-radius: 20px;

            font-size: 12px;

            font-weight: bold;
        }


        /* =========================
           CANCELLED
           ========================= */

        .cancelled {

            background: #fee2e2;

            color: #dc2626;

            padding: 6px 12px;

            border-radius: 20px;

            font-size: 12px;

            font-weight: bold;
        }


        /* =========================
           OTHER BOOKING STATUS
           ========================= */

        .booking-other {

            background: #e0f2fe;

            color: #0369a1;

            padding: 6px 12px;

            border-radius: 20px;

            font-size: 12px;

            font-weight: bold;
        }


        /* =========================
           PAYMENT METHOD
           ========================= */

        .upi {

            background: #eff6ff;

            color: #2563eb;

            padding: 6px 12px;

            border-radius: 20px;

            font-size: 12px;

            font-weight: bold;
        }


        .cash {

            background: #dcfce7;

            color: #15803d;

            padding: 6px 12px;

            border-radius: 20px;

            font-size: 12px;

            font-weight: bold;
        }


        .card {

            background: #fef3c7;

            color: #b45309;

            padding: 6px 12px;

            border-radius: 20px;

            font-size: 12px;

            font-weight: bold;
        }


        .method-other {

            background: #e0f2fe;

            color: #0369a1;

            padding: 6px 12px;

            border-radius: 20px;

            font-size: 12px;

            font-weight: bold;
        }


        .not-paid {

            background: #f1f5f9;

            color: #64748b;

            padding: 6px 12px;

            border-radius: 20px;

            font-size: 12px;

            font-weight: bold;
        }


        /* =========================
           PAYMENT STATUS
           ========================= */

        .paid {

            background: #dcfce7;

            color: #15803d;

            padding: 6px 12px;

            border-radius: 20px;

            font-size: 12px;

            font-weight: bold;
        }


        .pending {

            background: #fef3c7;

            color: #b45309;

            padding: 6px 12px;

            border-radius: 20px;

            font-size: 12px;

            font-weight: bold;
        }


        .failed {

            background: #fee2e2;

            color: #dc2626;

            padding: 6px 12px;

            border-radius: 20px;

            font-size: 12px;

            font-weight: bold;
        }


        /* =========================
           CANCEL BUTTON
           ========================= */

        .cancel-btn {

            background: #dc2626;

            color: white;

            border: none;

            padding: 7px 14px;

            border-radius: 6px;

            cursor: pointer;

            font-size: 12px;

            font-weight: bold;

            transition: 0.3s;
        }


        .cancel-btn:hover {

            background: #b91c1c;
        }


        /* =========================
           EMPTY
           ========================= */

        .empty {

            text-align: center;

            padding: 60px 20px;

            color: #64748b;
        }


        .empty-icon {

            font-size: 50px;

            margin-bottom: 15px;
        }


        .empty h2 {

            color: #334155;

            margin-bottom: 8px;
        }


        /* =========================
           BACK BUTTON
           ========================= */

        .back-section {

            text-align: center;

            margin-top: 30px;
        }


        .back-btn {

            display: inline-block;

            padding: 11px 24px;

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


            .container {

                padding: 15px;
            }


            .title h1 {

                font-size: 27px;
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

        🚗 Car Rental System

    </div>


    <div class="nav-links">

        <a href="index.jsp">
            Home
        </a>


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
     MAIN
     ========================= -->

<div class="container">


    <!-- =========================
         TITLE
         ========================= -->

    <div class="title">

        <div class="title-icon">
            📋
        </div>


        <h1>
            Booking History
        </h1>


        <p>
            View and manage your car bookings.
        </p>

    </div>



    <!-- =========================
         TABLE
         ========================= -->

    <div class="table-box">


<%
    if (bookings != null && !bookings.isEmpty()) {
%>


        <table>


            <thead>

                <tr>

                    <th>
                        Booking ID
                    </th>

                    <th>
                        Customer
                    </th>

                    <th>
                        Car
                    </th>

                    <th>
                        Model
                    </th>

                    <th>
                        Pickup Date
                    </th>

                    <th>
                        Return Date
                    </th>

                    <th>
                        Amount
                    </th>

                    <th>
                        Booking Status
                    </th>

                    <th>
                        Payment Method
                    </th>

                    <th>
                        Payment Status
                    </th>

                    <th>
                        Payment Date
                    </th>

                    <th>
                        Action
                    </th>

                </tr>

            </thead>


            <tbody>


<%
        for (Map<String, Object> booking : bookings) {
%>


                <tr>


                    <!-- BOOKING ID -->

                    <td class="booking-id">

                        <%= booking.get("booking_id") %>

                    </td>


                    <!-- CUSTOMER -->

                    <td class="customer">

                        <%= booking.get("name") %>

                    </td>


                    <!-- CAR -->

                    <td>

                        <%= booking.get("car_name") %>

                    </td>


                    <!-- MODEL -->

                    <td>

                        <%= booking.get("model") %>

                    </td>


                    <!-- PICKUP DATE -->

                    <td>

                        <%= booking.get("pickup_date") %>

                    </td>


                    <!-- RETURN DATE -->

                    <td>

                        <%= booking.get("return_date") %>

                    </td>


                    <!-- AMOUNT -->

                    <td class="amount">

                        ₹<%= booking.get("total_amount") %>

                    </td>


                    <!-- =========================
                         BOOKING STATUS
                         ========================= -->

                    <td>

<%
        Object bookingStatusObject =
            booking.get("status");

        String bookingStatus =
            bookingStatusObject == null
                ? "Unknown"
                : String.valueOf(bookingStatusObject);
%>


<%
        if ("Booked".equalsIgnoreCase(bookingStatus)) {
%>

                        <span class="booked">
                            Booked
                        </span>

<%
        } else if ("Cancelled".equalsIgnoreCase(bookingStatus)) {
%>

                        <span class="cancelled">
                            Cancelled
                        </span>

<%
        } else {
%>

                        <span class="booking-other">
                            <%= bookingStatus %>
                        </span>

<%
        }
%>

                    </td>


                    <!-- =========================
                         PAYMENT METHOD
                         ========================= -->

                    <td>

<%
        Object methodObject =
            booking.get("payment_method");

        String paymentMethod;

        if (methodObject == null) {

            paymentMethod = "Not Paid";

        } else {

            paymentMethod =
                String.valueOf(methodObject);

            if (paymentMethod.trim().isEmpty() ||
                "null".equalsIgnoreCase(paymentMethod)) {

                paymentMethod = "Not Paid";
            }
        }
%>


<%
        if ("UPI".equalsIgnoreCase(paymentMethod)) {
%>

                        <span class="upi">
                            UPI
                        </span>

<%
        } else if ("Cash".equalsIgnoreCase(paymentMethod)) {
%>

                        <span class="cash">
                            Cash
                        </span>

<%
        } else if ("Card".equalsIgnoreCase(paymentMethod)) {
%>

                        <span class="card">
                            Card
                        </span>

<%
        } else {
%>

                        <span class="not-paid">
                            <%= paymentMethod %>
                        </span>

<%
        }
%>

                    </td>


                    <!-- =========================
                         PAYMENT STATUS
                         ========================= -->

                    <td>

<%
        Object paymentStatusObject =
            booking.get("payment_status");

        String paymentStatus;

        if (paymentStatusObject == null) {

            paymentStatus = "Not Paid";

        } else {

            paymentStatus =
                String.valueOf(paymentStatusObject);

            if (paymentStatus.trim().isEmpty() ||
                "null".equalsIgnoreCase(paymentStatus)) {

                paymentStatus = "Not Paid";
            }
        }
%>


<%
        if ("Paid".equalsIgnoreCase(paymentStatus)) {
%>

                        <span class="paid">
                            Paid
                        </span>

<%
        } else if ("Pending".equalsIgnoreCase(paymentStatus)) {
%>

                        <span class="pending">
                            Pending
                        </span>

<%
        } else if ("Failed".equalsIgnoreCase(paymentStatus)) {
%>

                        <span class="failed">
                            Failed
                        </span>

<%
        } else {
%>

                        <span class="not-paid">
                            Not Paid
                        </span>

<%
        }
%>

                    </td>


                    <!-- =========================
                         PAYMENT DATE
                         ========================= -->

                    <td>

<%
        Object paymentDate =
            booking.get("payment_date");

        if (paymentDate == null ||
            "null".equalsIgnoreCase(
                String.valueOf(paymentDate)
            )) {
%>

                        -

<%
        } else {
%>

                        <%= paymentDate %>

<%
        }
%>

                    </td>


                    <!-- =========================
                         ACTION
                         ========================= -->

                    <td>

<%
        if ("Booked".equalsIgnoreCase(bookingStatus)) {
%>

                        <form action="CancelBookingServlet"
                              method="get"
                              style="display:inline;">

                            <input type="hidden"
                                   name="booking_id"
                                   value="<%= booking.get("booking_id") %>">


                            <button type="submit"
                                    class="cancel-btn"
                                    onclick="return confirm('Are you sure you want to cancel this booking?');">

                                Cancel

                            </button>

                        </form>

<%
        } else {
%>

                        -

<%
        }
%>

                    </td>


                </tr>


<%
        }
%>


            </tbody>


        </table>


<%
    } else {
%>


        <!-- =========================
             EMPTY
             ========================= -->

        <div class="empty">

            <div class="empty-icon">
                📋
            </div>


            <h2>
                No Bookings Found
            </h2>


            <p>
                You have not made any car bookings yet.
            </p>

        </div>


<%
    }
%>


    </div>



    <!-- =========================
         BACK BUTTON
         ========================= -->

    <div class="back-section">

        <a href="CarServlet"
           class="back-btn">

            ← Back to Available Cars

        </a>

    </div>


</div>



<!-- =========================
     FOOTER
     ========================= -->

<footer>

    ©️ 2026 Car Rental System | All Rights Reserved

</footer>


</body>

</html>