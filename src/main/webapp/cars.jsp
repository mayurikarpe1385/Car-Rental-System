<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<%
    List<Map<String, Object>> cars =
        (List<Map<String, Object>>) request.getAttribute("cars");
%>
<!DOCTYPE html>
<html>

<head>

    <title>Cars | Car Rental System</title>

    <!-- Font Awesome Icons -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <style>

        /* ================= GENERAL ================= */

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html {
            scroll-behavior: smooth;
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

            position: relative;

            transition: 0.3s;
        }


        .nav-links a:hover {

            color: #38bdf8;
        }


        .nav-links a.active {

            color: #38bdf8;
        }


        .nav-links a.active::after {

            content: "";

            position: absolute;

            left: 0;

            bottom: 0;

            width: 100%;

            height: 3px;

            background: #38bdf8;

            border-radius: 5px;

            box-shadow:
                0 0 8px rgba(56,189,248,0.5);
        }



        /* ================= PAGE TOP ================= */

        .page-top {

            background: #eef6ff;

            padding: 55px 7% 45px;

            border-bottom:
                1px solid #dbeafe;
        }


        .page-top-content {

            max-width: 1200px;

            margin: auto;

            display: flex;

            justify-content: space-between;

            align-items: center;

            gap: 30px;
        }


        .page-heading small {

            color: #2563eb;

            font-size: 12px;

            font-weight: bold;

            letter-spacing: 2px;

            text-transform: uppercase;
        }


        .page-heading h1 {

            color: #0f172a;

            font-size: 40px;

            margin: 10px 0;
        }


        .page-heading p {

            color: #64748b;

            font-size: 16px;

            line-height: 1.6;

            max-width: 650px;
        }


        /* ================= TOP ICON ================= */

        .top-icon {

            width: 95px;

            height: 95px;

            border-radius: 20px;

            background: white;

            display: flex;

            align-items: center;

            justify-content: center;

            color: #2563eb;

            font-size: 45px;

            box-shadow:
                0 8px 25px rgba(15,23,42,0.08);

            flex-shrink: 0;
        }



        /* ================= SEARCH / FILTER ================= */

        .filter-box {

            max-width: 1200px;

            margin: 35px auto 0;

            background: white;

            padding: 18px;

            border-radius: 12px;

            box-shadow:
                0 7px 22px rgba(15,23,42,0.08);

            display: flex;

            gap: 15px;

            align-items: center;

            flex-wrap: wrap;
        }


        .search-box {

            flex: 1;

            min-width: 220px;

            position: relative;
        }


        .search-box i {

            position: absolute;

            left: 15px;

            top: 14px;

            color: #64748b;
        }


        .search-box input,
        .filter-box select {

            width: 100%;

            padding: 12px 15px;

            border: 1px solid #cbd5e1;

            border-radius: 7px;

            outline: none;

            font-size: 14px;

            color: #1e293b;

            background: white;
        }


        .search-box input {

            padding-left: 42px;
        }


        .search-box input:focus,
        .filter-box select:focus {

            border-color: #38bdf8;

            box-shadow:
                0 0 0 3px rgba(56,189,248,0.12);
        }


        .filter-box select {

            width: 180px;
        }



        /* ================= CARS SECTION ================= */

        .cars-section {

            max-width: 1200px;

            margin: auto;

            padding: 65px 20px 90px;
        }


        .section-heading {

            display: flex;

            justify-content: space-between;

            align-items: center;

            margin-bottom: 30px;
        }


        .section-heading h2 {

            color: #0f172a;

            font-size: 28px;

            margin-bottom: 7px;
        }


        .section-heading p {

            color: #64748b;

            font-size: 14px;
        }



        /* ================= CAR GRID ================= */

        .car-grid {

            display: grid;

            grid-template-columns:
                repeat(3, 1fr);

            gap: 28px;
        }



        /* ================= CAR CARD ================= */

        .car-card {

            background: white;

            border-radius: 14px;

            overflow: hidden;

            border: 1px solid #e2e8f0;

            box-shadow:
                0 7px 22px rgba(15,23,42,0.08);

            transition: 0.3s;
        }


        .car-card:hover {

            transform: translateY(-7px);

            box-shadow:
                0 15px 35px rgba(15,23,42,0.14);
        }



        /* ================= CAR IMAGE ================= */

        .car-image {

            height: 210px;

            position: relative;

            overflow: hidden;
        }


        .car-image img {

            width: 100%;

            height: 100%;

            object-fit: cover;

            transition: 0.5s;
        }


        .car-card:hover .car-image img {

            transform: scale(1.06);
        }


        /* ================= AVAILABILITY ================= */

        .availability {

            position: absolute;

            top: 15px;

            left: 15px;

            background: #dcfce7;

            color: #15803d;

            padding: 6px 12px;

            border-radius: 20px;

            font-size: 12px;

            font-weight: bold;
        }



        /* ================= CARD BODY ================= */

        .car-body {

            padding: 22px;
        }


        .car-name-row {

            display: flex;

            justify-content: space-between;

            align-items: center;

            gap: 10px;

            margin-bottom: 10px;
        }


        .car-name-row h3 {

            color: #0f172a;

            font-size: 20px;
        }


        .car-type {

            color: #2563eb;

            background: #eff6ff;

            padding: 5px 9px;

            border-radius: 5px;

            font-size: 11px;

            font-weight: bold;

            white-space: nowrap;
        }



        /* ================= CAR INFORMATION ================= */

        .car-info {

            display: flex;

            gap: 18px;

            color: #64748b;

            font-size: 13px;

            padding: 10px 0 15px;

            border-bottom:
                1px solid #e2e8f0;
        }


        .car-info span {

            display: flex;

            align-items: center;

            gap: 6px;
        }


        .car-info i {

            color: #2563eb;
        }



        /* ================= PRICE + BOOK ================= */

        .car-bottom {

            display: flex;

            justify-content: space-between;

            align-items: center;

            gap: 10px;

            padding-top: 17px;
        }


        .price {

            color: #2563eb;

            font-size: 21px;

            font-weight: bold;
        }


        .price span {

            color: #64748b;

            font-size: 12px;

            font-weight: normal;
        }



        /* ================= PILL BOOK BUTTON ================= */

        .book-btn {

            display: inline-flex;

            align-items: center;

            justify-content: center;

            gap: 8px;

            background: #38bdf8;

            color: #0f172a;

            text-decoration: none;

            padding: 11px 20px;

            border-radius: 30px;

            font-size: 14px;

            font-weight: bold;

            transition: 0.3s;

            box-shadow:
                0 6px 18px rgba(56,189,248,0.25);

            white-space: nowrap;
        }


        .book-btn:hover {

            background: #0ea5e9;

            color: white;

            transform: translateY(-3px);

            box-shadow:
                0 10px 25px rgba(56,189,248,0.40);
        }


        /* ================= FOOTER ================= */

        footer {

            background: #0f172a;

            color: #cbd5e1;

            text-align: center;

            padding: 25px;
        }


        footer p {

            font-size: 14px;
        }




        /* ================= RESPONSIVE ================= */

        @media(max-width: 900px) {

            .car-grid {

                grid-template-columns:
                    repeat(2, 1fr);
            }


            .page-top-content {

                flex-direction: column;

                align-items: flex-start;
            }

        }



        @media(max-width: 650px) {

            .navbar {

                padding: 18px 25px;

                flex-direction: column;

                gap: 15px;
            }


            .nav-links a {

                margin-left: 10px;

                margin-right: 10px;
            }


            .page-top {

                padding: 40px 20px;
            }


            .page-heading h1 {

                font-size: 32px;
            }


            .top-icon {

                display: none;
            }


            .car-grid {

                grid-template-columns: 1fr;
            }


            .section-heading {

                flex-direction: column;

                align-items: flex-start;

                gap: 8px;
            }


            .car-bottom {

                align-items: center;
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

    <a href="CarServlet" class="active">
        Cars
    </a>

    <a href="BookingHistoryServlet">
        Booking History
    </a>

    <a href="About.jsp">
        About
    </a>

    <a href="#">
        Contact
    </a>
    
    <a href="LogoutServlet">Logout</a>

</div>

</nav>



<!-- ================= PAGE TOP ================= -->

<section class="page-top">

    <div class="page-top-content">


        <div class="page-heading">

            <small>
                OUR VEHICLES
            </small>


            <h1>
                Find the Right Car for Your Journey
            </h1>


            <p>

                Explore our available vehicles and choose
                a car that fits your comfort and budget.

            </p>

        </div>


        <div class="top-icon">

            <i class="fa-solid fa-car-side"></i>

        </div>

    </div>



    <!-- ================= FILTER ================= -->

    <div class="filter-box">


        <div class="search-box">

            <i class="fa-solid fa-magnifying-glass"></i>

            <input
                type="text"
                placeholder="Search car...">

        </div>


        <select>

            <option>All Types</option>

            <option>Hatchback</option>

            <option>Sedan</option>

            <option>SUV</option>

        </select>


        <select>

            <option>Price Range</option>

            <option>Below ₹1500</option>

            <option>₹1500 - ₹2500</option>

            <option>Above ₹2500</option>

        </select>

    </div>

</section>



<!-- ================= CAR SECTION ================= -->

<section class="cars-section">


    <div class="section-heading">

        <div>

            <h2>
                Available Cars
            </h2>

            <p>
                Choose your preferred vehicle
            </p>

        </div>

    </div>
    
    <div class="car-grid">

<%
    if (cars != null && !cars.isEmpty()) {

        for (Map<String, Object> car : cars) {

            int carId = ((Number) car.get("car_id")).intValue();

            String carName = String.valueOf(car.get("car_name"));

            String model = String.valueOf(car.get("model"));

            String carType = String.valueOf(car.get("car_type"));

            double rent =
                ((Number) car.get("rent_per_day")).doubleValue();

            String status = String.valueOf(car.get("status"));

            String image;

            if (carId == 1) {
                image = "https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?auto=format&fit=crop&w=900&q=85";
            }
            else if (carId == 2) {
                image = "https://images.unsplash.com/photo-1550355291-bbee04a92027?auto=format&fit=crop&w=900&q=85";
            }
            else if (carId == 3) {
                image = "https://images.unsplash.com/photo-1606664515524-ed2f786a0bd6?auto=format&fit=crop&w=900&q=85";
            }
            else if (carId == 4) {
                image = "https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?auto=format&fit=crop&w=900&q=85";
            }
            else {
                image = "https://images.unsplash.com/photo-1504215680853-026ed2a45def?auto=format&fit=crop&w=900&q=85";
            }
%>

    <div class="car-card">

        <div class="car-image">

            <img src="<%= image %>"
                 alt="<%= carName %>">

            <% if ("Available".equalsIgnoreCase(status)) { %>

                <span class="availability">
                    Available
                </span>

            <% } else { %>

                <span class="availability"
                      style="background:#fee2e2;color:#dc2626;">
                    Not Available
                </span>

            <% } %>

        </div>


        <div class="car-body">

            <div class="car-name-row">

                <h3>
                    <%= carName %>
                </h3>

                <span class="car-type">
                    <%= carType %>
                </span>

            </div>


            <div class="car-info">

                <span>
                    <i class="fa-solid fa-car"></i>
                    <%= model %>
                </span>

                <span>
                    <i class="fa-solid fa-tag"></i>
                    <%= carType %>
                </span>

            </div>


            <div class="car-bottom">

                <div class="price">

                    ₹<%= String.format("%.0f", rent) %>

                    <span>/day</span>

                </div>


<a href="Booking.jsp?car_id=<%= carId %>" class="book-btn">
    <i class="fa-solid fa-calendar-check"></i>
    Book Now
</a>
            </div>

        </div>

    </div>

<%
        }
    }
    else {
%>

    <div style="
        grid-column:1/-1;
        text-align:center;
        padding:70px 20px;
        color:#64748b;">

        <i class="fa-solid fa-car"
           style="
           font-size:45px;
           color:#38bdf8;
           margin-bottom:20px;">
        </i>

        <h2>No Cars Available</h2>

        <p>
            There are currently no cars in the database.
        </p>

    </div>

<%
    }
%>

</div>






</section>


    <!-- ================= FOOTER ================= -->

    <footer>

        <p>

            © 2026 Car Rental System | All Rights Reserved

        </p>

    </footer>


</body>

</html>