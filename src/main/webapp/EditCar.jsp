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
    // GET CAR ID
    // =========================

    String carId = request.getParameter("car_id");

    if (carId == null || carId.trim().isEmpty()) {
%>

        <h2>Car ID is missing!</h2>

<%
        return;
    }

    // =========================
    // GET CAR DETAILS
    // =========================

    String carName =
        request.getParameter("car_name");

    String model =
        request.getParameter("model");

    String carType =
        request.getParameter("car_type");

    String rentPerDay =
        request.getParameter("rent_per_day");

    String status =
        request.getParameter("status");
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Edit Car | Car Rental System</title>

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

            box-shadow:
                0 3px 12px rgba(0,0,0,0.20);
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

        /* ================= SECTION ================= */

        .section {

            min-height: calc(100vh - 75px);

            display: flex;

            justify-content: center;

            align-items: center;

            padding: 50px 20px;
        }

        /* ================= CONTAINER ================= */

        .container {

            width: 100%;

            max-width: 650px;

            background: white;

            padding: 40px;

            border-radius: 16px;

            box-shadow:
                0 10px 30px rgba(15,23,42,0.12);
        }

        /* ================= TITLE ================= */

        .title {

            text-align: center;

            margin-bottom: 30px;
        }

        .title-icon {

            font-size: 42px;

            margin-bottom: 10px;
        }

        .title h1 {

            color: #0f172a;

            font-size: 30px;

            margin-bottom: 8px;
        }

        .title p {

            color: #64748b;

            font-size: 14px;
        }

        /* ================= CAR ID ================= */

        .car-id {

            background: #f0f9ff;

            border-left: 4px solid #38bdf8;

            padding: 12px;

            margin-bottom: 25px;

            border-radius: 6px;

            color: #334155;

            font-size: 14px;
        }

        /* ================= FORM ================= */

        .form-group {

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

            transition: 0.3s;
        }

        .form-group input:focus,
        .form-group select:focus {

            border-color: #38bdf8;

            box-shadow:
                0 0 0 3px rgba(56,189,248,0.12);
        }

        /* ================= BUTTONS ================= */

        .button-group {

            display: flex;

            gap: 15px;

            margin-top: 25px;
        }

        .update-btn {

            flex: 1;

            border: none;

            background: #38bdf8;

            color: #0f172a;

            padding: 14px;

            border-radius: 30px;

            font-size: 16px;

            font-weight: bold;

            cursor: pointer;

            transition: 0.3s;
        }

        .update-btn:hover {

            background: #0ea5e9;

            color: white;

            transform: translateY(-2px);
        }

        .cancel-btn {

            flex: 1;

            border: 1px solid #cbd5e1;

            background: white;

            color: #475569;

            padding: 14px;

            border-radius: 30px;

            font-size: 16px;

            font-weight: bold;

            text-decoration: none;

            text-align: center;

            transition: 0.3s;
        }

        .cancel-btn:hover {

            background: #f1f5f9;

            color: #0f172a;
        }

        /* ================= RESPONSIVE ================= */

        @media(max-width: 600px) {

            .navbar {

                padding: 18px 25px;

                flex-direction: column;

                gap: 15px;
            }

            .nav-links {

                gap: 15px;
            }

            .container {

                padding: 25px;
            }

            .button-group {

                flex-direction: column;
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

        <a href="AdminDashboard.jsp">
            Dashboard
        </a>

        <a href="AdminCarsServlet">
            Manage Cars
        </a>

        <a href="LogoutServlet">
            Logout
        </a>

    </div>

</nav>


<!-- ================= EDIT SECTION ================= -->

<section class="section">


    <div class="container">


        <!-- TITLE -->

        <div class="title">

            <div class="title-icon">
                ✏️
            </div>

            <h1>
                Edit Car
            </h1>

            <p>
                Update the details of this rental car.
            </p>

        </div>


        <!-- CAR ID -->

        <div class="car-id">

            <b>Car ID:</b>
            <%= carId %>

        </div>


        <!-- ================= FORM ================= -->

        <form action="UpdateCarServlet"
              method="post">


            <!-- HIDDEN CAR ID -->

            <input
                type="hidden"
                name="car_id"
                value="<%= carId %>">


            <!-- CAR NAME -->

            <div class="form-group">

                <label>
                    Car Name
                </label>

                <input
                    type="text"
                    name="car_name"
                    value="<%= carName != null ? carName : "" %>"
                    placeholder="Enter car name"
                    maxlength="50"
                    required>

            </div>


            <!-- MODEL -->

            <div class="form-group">

                <label>
                    Model
                </label>

                <input
                    type="text"
                    name="model"
                    value="<%= model != null ? model : "" %>"
                    placeholder="Enter model"
                    maxlength="50"
                    required>

            </div>


            <!-- CAR TYPE -->

            <div class="form-group">

                <label>
                    Car Type
                </label>

                <select
                    name="car_type"
                    required>

                    <option value="">
                        -- Select Car Type --
                    </option>

                    <option value="Hatchback">
                        Hatchback
                    </option>

                    <option value="Sedan">
                        Sedan
                    </option>

                    <option value="SUV">
                        SUV
                    </option>

                    <option value="MUV">
                        MUV
                    </option>

                </select>

            </div>


            <!-- RENT -->

            <div class="form-group">

                <label>
                    Rent Per Day (₹)
                </label>

                <input
                    type="number"
                    name="rent_per_day"
                    value="<%= rentPerDay != null ? rentPerDay : "" %>"
                    min="1"
                    step="0.01"
                    required>

            </div>


            <!-- STATUS -->

            <div class="form-group">

                <label>
                    Car Status
                </label>

                <select
                    name="status"
                    required>

                    <option value="Available">
                        Available
                    </option>

                    <option value="Unavailable">
                        Unavailable
                    </option>

                </select>

            </div>


            <!-- BUTTONS -->

            <div class="button-group">

                <button
                    type="submit"
                    class="update-btn">

                    ✓ Update Car

                </button>


                <a
                    href="AdminCarsServlet"
                    class="cancel-btn">

                    Cancel

                </a>

            </div>


        </form>


    </div>

</section>


</body>

</html>