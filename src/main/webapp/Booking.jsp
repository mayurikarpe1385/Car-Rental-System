<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
// =========================
// CHECK LOGIN SESSION
// =========================

if (session.getAttribute("customer_id") == null) {

    response.sendRedirect("Login.jsp");
    return;
}

String customerName =
        (String) session.getAttribute("customer_name");

String customerEmail =
        (String) session.getAttribute("email");

String carId =
        request.getParameter("car_id");
%>

<!DOCTYPE html>
<html>

<head>

    <title>Book Car | Car Rental System</title>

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
        }

        /* ================= NAVBAR ================= */

        .navbar {
            background: #0f172a;
            padding: 18px 60px;

            display: flex;
            justify-content: space-between;
            align-items: center;

            box-shadow: 0 3px 12px rgba(0,0,0,0.2);
        }

        .logo {
            color: #38bdf8;
            font-size: 25px;
            font-weight: bold;

            display: flex;
            align-items: center;
            gap: 9px;
        }

        .logo i {
            font-size: 24px;
        }

        .nav-links {
            display: flex;
            align-items: center;
        }

        .nav-links a {
            color: white;
            text-decoration: none;

            margin-left: 30px;

            font-size: 16px;

            padding: 8px 0;

            transition: 0.3s;
        }

        .nav-links a:hover {
            color: #38bdf8;
        }

        /* ================= PAGE ================= */

        .booking-section {

            min-height: calc(100vh - 75px);

            display: flex;

            justify-content: center;

            align-items: center;

            padding: 60px 20px;
        }

        .booking-container {

            width: 100%;

            max-width: 650px;

            background: white;

            padding: 40px;

            border-radius: 16px;

            box-shadow:
                0 10px 30px rgba(15,23,42,0.12);
        }

        .booking-title {

            text-align: center;

            margin-bottom: 30px;
        }

        .booking-title i {

            font-size: 40px;

            color: #2563eb;

            margin-bottom: 12px;
        }

        .booking-title h1 {

            color: #0f172a;

            font-size: 30px;

            margin-bottom: 8px;
        }

        .booking-title p {

            color: #64748b;

            font-size: 14px;
        }

        /* ================= FORM ================= */

        .form-row {

            display: flex;

            gap: 20px;
        }

        .form-group {

            flex: 1;

            margin-bottom: 20px;
        }

        .form-group label {

            display: block;

            color: #334155;

            font-size: 14px;

            font-weight: bold;

            margin-bottom: 8px;
        }

        .form-group input,
        .form-group select {

            width: 100%;

            padding: 13px 15px;

            border: 1px solid #cbd5e1;

            border-radius: 8px;

            outline: none;

            font-size: 14px;

            background: white;
        }

        .form-group input:focus,
        .form-group select:focus {

            border-color: #38bdf8;

            box-shadow:
                0 0 0 3px rgba(56,189,248,0.12);
        }

        /* Automatically filled fields */

        .readonly-field {

            background: #f8fafc !important;

            color: #475569;

            cursor: not-allowed;
        }

        /* ================= BUTTON ================= */

        .confirm-btn {

            width: 100%;

            border: none;

            background: #38bdf8;

            color: #0f172a;

            padding: 14px;

            border-radius: 30px;

            font-size: 16px;

            font-weight: bold;

            cursor: pointer;

            transition: 0.3s;

            box-shadow:
                0 6px 18px rgba(56,189,248,0.3);
        }

        .confirm-btn:hover {

            background: #0ea5e9;

            color: white;

            transform: translateY(-3px);
        }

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

        /* ================= RESPONSIVE ================= */

        @media(max-width: 600px) {

            .navbar {

                padding: 18px 25px;

                flex-direction: column;

                gap: 15px;
            }

            .nav-links a {

                margin-left: 10px;

                margin-right: 10px;
            }

            .booking-container {

                padding: 25px;
            }

            .form-row {

                flex-direction: column;

                gap: 0;
            }

        }

    </style>

</head>


<body>


<!-- ================= NAVBAR ================= -->

<nav class="navbar">

    <div class="logo">

        <i class="fa-solid fa-car-side"></i>

        Car Rental System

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


<!-- ================= BOOKING SECTION ================= -->

<section class="booking-section">

    <div class="booking-container">


        <!-- ================= TITLE ================= -->

        <div class="booking-title">

            <i class="fa-solid fa-calendar-check"></i>

            <h1>
                Book Your Car
            </h1>

            <p>
                Enter your details to complete your car booking.
            </p>

        </div>


        <!-- ================= BOOKING FORM ================= -->

        <form action="BookingServlet" method="post">


            <!-- ================= CAR ID ================= -->

            <input type="hidden"
                   name="car_id"
                   value="<%= carId %>">


            <!-- ================= CUSTOMER NAME ================= -->

            <div class="form-group">

                <label>

                    <i class="fa-solid fa-user"></i>

                    Customer Name

                </label>


                <input
                    type="text"
                    name="name"
                    value="<%= customerName %>"
                    class="readonly-field"
                    readonly
                    required>

            </div>


            <!-- ================= EMAIL ================= -->

            <div class="form-group">

                <label>

                    <i class="fa-solid fa-envelope"></i>

                    Email

                </label>


                <input
                    type="email"
                    name="email"
                    value="<%= customerEmail %>"
                    class="readonly-field"
                    readonly
                    required>

            </div>


            <!-- ================= PHONE ================= -->

            <div class="form-group">

                <label>

                    <i class="fa-solid fa-phone"></i>

                    Phone Number

                </label>


                <input
                    type="text"
                    name="phone"
                    placeholder="Enter your phone number"
                    maxlength="15"
                    required>

            </div>


            <!-- ================= DATES ================= -->

            <div class="form-row">


                <!-- PICKUP DATE -->

                <div class="form-group">

                    <label>

                        <i class="fa-solid fa-calendar"></i>

                        Start Date

                    </label>


                    <input
                        type="date"
                        name="pickup_date"
                        id="pickupDate"
                        required>

                </div>


                <!-- RETURN DATE -->

                <div class="form-group">

                    <label>

                        <i class="fa-solid fa-calendar-check"></i>

                        End Date

                    </label>


                    <input
                        type="date"
                        name="return_date"
                        id="returnDate"
                        required>

                </div>


            </div>


            <!-- ================= CONFIRM BUTTON ================= -->

            <button
                type="submit"
                class="confirm-btn">

                <i class="fa-solid fa-check"></i>

                Confirm Booking

            </button>


        </form>


        <!-- ================= BACK ================= -->

        <a href="CarServlet"
           class="back-link">

            ← Back to Available Cars

        </a>


    </div>

</section>


<!-- ================= DATE VALIDATION ================= -->

<script>

    const pickupDate =
        document.getElementById("pickupDate");

    const returnDate =
        document.getElementById("returnDate");


    // Get today's date

    const today =
        new Date().toISOString().split("T")[0];


    // Pickup date cannot be before today

    pickupDate.min = today;


    // Return date cannot be before pickup date

    pickupDate.addEventListener("change", function () {

        returnDate.min = pickupDate.value;


        // Clear invalid return date

        if (returnDate.value &&
            returnDate.value < pickupDate.value) {

            returnDate.value = "";

        }

    });

</script>


</body>

</html>