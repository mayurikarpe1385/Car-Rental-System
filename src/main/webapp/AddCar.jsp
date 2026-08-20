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
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Add New Car | Car Rental System</title>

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

            box-shadow: 0 3px 12px rgba(0,0,0,0.20);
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

        /* ================= MAIN SECTION ================= */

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

        .add-btn {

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

        .add-btn:hover {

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

        /* ================= INFO ================= */

        .info {

            margin-top: 25px;

            padding: 14px;

            background: #f0f9ff;

            border-left: 4px solid #38bdf8;

            border-radius: 6px;

            color: #475569;

            font-size: 13px;

            line-height: 1.6;
        }

        /* ================= FOOTER ================= */

        footer {

            background: #0f172a;

            color: #cbd5e1;

            text-align: center;

            padding: 20px;

            font-size: 13px;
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


<!-- ================= ADD CAR SECTION ================= -->

<section class="section">

    <div class="container">


        <!-- TITLE -->

        <div class="title">

            <div class="title-icon">
                🚗
            </div>

            <h1>
                Add New Car
            </h1>

            <p>
                Add a new vehicle to your rental fleet.
            </p>

        </div>


        <!-- ================= FORM ================= -->

        <form action="AddCarServlet" method="post">


            <!-- CAR NAME -->

            <div class="form-group">

                <label>
                    Car Name
                </label>

                <input
                    type="text"
                    name="car_name"
                    placeholder="Example: Swift"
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
                    placeholder="Example: VXI"
                    maxlength="50"
                    required>

            </div>


            <!-- CAR TYPE -->

            <div class="form-group">

                <label>
                    Car Type
                </label>

                <select name="car_type" required>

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


            <!-- RENT PER DAY -->

            <div class="form-group">

                <label>
                    Rent Per Day (₹)
                </label>

                <input
                    type="number"
                    name="rent_per_day"
                    placeholder="Example: 1500"
                    min="1"
                    step="0.01"
                    required>

            </div>


            <!-- STATUS -->

            <div class="form-group">

                <label>
                    Car Status
                </label>

                <select name="status" required>

                    <option value="Available">
                        Available
                    </option>

                    <option value="Unavailable">
                        Unavailable
                    </option>

                </select>

            </div>


            <!-- ================= BUTTONS ================= -->

            <div class="button-group">

                <button
                    type="submit"
                    class="add-btn">

                    + Add Car

                </button>


                <a
                    href="AdminCarsServlet"
                    class="cancel-btn">

                    Cancel

                </a>

            </div>


        </form>


        <!-- ================= INFO ================= -->

        <div class="info">

            <b>Note:</b>
            Enter the correct car details.
            After clicking <b>Add Car</b>, the new car
            will be saved in the database and displayed
            in the Manage Cars section.

        </div>


    </div>

</section>


<!-- ================= FOOTER ================= -->

<footer>

    ©️ 2026 Car Rental System | Admin Panel

</footer>


</body>

</html>