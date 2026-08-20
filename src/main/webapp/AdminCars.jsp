<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<%
    // =========================
    // CHECK ADMIN LOGIN
    // =========================

    if (session.getAttribute("admin_id") == null) {

        response.sendRedirect("AdminLogin.jsp");

        return;
    }

    List<Map<String, Object>> cars =
        (List<Map<String, Object>>)
        request.getAttribute("cars");
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Manage Cars | Admin</title>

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
            transition: 0.3s;
        }

        .nav-links a:hover {
            color: #38bdf8;
        }

        /* ================= CONTAINER ================= */

        .container {
            max-width: 1200px;
            margin: 50px auto;
            padding: 20px;
        }

        /* ================= TITLE ================= */

        .title {
            text-align: center;
            margin-bottom: 30px;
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

        /* ================= ADD BUTTON ================= */

        .top-section {
            display: flex;
            justify-content: flex-end;
            margin-bottom: 20px;
        }

        .add-btn {
            display: inline-block;
            background: #38bdf8;
            color: #0f172a;
            padding: 11px 20px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s;
        }

        .add-btn:hover {
            background: #0ea5e9;
            color: white;
            transform: translateY(-2px);
        }

        /* ================= TABLE ================= */

        .table-box {
            background: white;
            padding: 20px;
            border-radius: 15px;

            box-shadow:
                0 8px 25px rgba(15,23,42,0.10);

            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 950px;
        }

        th {
            background: #0f172a;
            color: white;
            padding: 14px;
            text-align: left;
            white-space: nowrap;
        }

        td {
            padding: 14px;
            border-bottom: 1px solid #e2e8f0;
            white-space: nowrap;
        }

        tr:hover {
            background: #f8fafc;
        }

        /* ================= ID ================= */

        .id {
            color: #2563eb;
            font-weight: bold;
        }

        /* ================= AMOUNT ================= */

        .amount {
            color: #2563eb;
            font-weight: bold;
        }

        /* ================= STATUS ================= */

        .available {
            background: #dcfce7;
            color: #15803d;

            padding: 6px 12px;

            border-radius: 20px;

            font-size: 12px;
            font-weight: bold;
        }

        .unavailable {
            background: #fee2e2;
            color: #dc2626;

            padding: 6px 12px;

            border-radius: 20px;

            font-size: 12px;
            font-weight: bold;
        }

        /* ================= EDIT BUTTON ================= */

        .edit-btn {
            display: inline-block;

            background: #38bdf8;

            color: #0f172a;

            padding: 7px 16px;

            border-radius: 6px;

            text-decoration: none;

            font-size: 12px;

            font-weight: bold;

            transition: 0.3s;
        }

        .edit-btn:hover {
            background: #0ea5e9;

            color: white;

            transform: translateY(-1px);
        }
        
            .delete-btn {
    display: inline-block;
    background: #ef4444;
    color: white;
    padding: 7px 14px;
    border-radius: 6px;
    text-decoration: none;
    font-size: 12px;
    font-weight: bold;
    margin-left: 6px;
    transition: 0.3s;
}

.delete-btn:hover {
    background: #dc2626;
}

        /* ================= EMPTY ================= */

        .empty {
            text-align: center;
            padding: 50px;
            color: #64748b;
        }

        .empty h2 {
            margin-bottom: 10px;
            color: #334155;
        }

        /* ================= BACK BUTTON ================= */

        .back-btn {
            display: inline-block;

            margin-top: 25px;

            padding: 11px 22px;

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

            .nav-links {
                gap: 15px;
            }

            .container {
                padding: 15px;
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

        <a href="LogoutServlet">
            Logout
        </a>

    </div>

</nav>


<!-- ================= MAIN ================= -->

<div class="container">


    <!-- TITLE -->

    <div class="title">

        <h1>
            Manage Cars
        </h1>

        <p>
            View and manage all rental cars.
        </p>

    </div>


    <!-- ADD CAR -->

    <div class="top-section">

        <a
            href="${pageContext.request.contextPath}/AddCar.jsp"
            class="add-btn">

            + Add New Car

        </a>

    </div>


    <!-- ================= TABLE ================= -->

    <div class="table-box">

<%
    if (cars != null && !cars.isEmpty()) {
%>

        <table>

            <thead>

                <tr>

                    <th>Car ID</th>

                    <th>Car Name</th>

                    <th>Model</th>

                    <th>Car Type</th>

                    <th>Rent / Day</th>

                    <th>Status</th>

                    <th>Action</th>

                </tr>

            </thead>


            <tbody>

<%
        for (Map<String, Object> car : cars) {
%>

                <tr>

                    <!-- CAR ID -->

                    <td class="id">
                        <%= car.get("car_id") %>
                    </td>


                    <!-- CAR NAME -->

                    <td>
                        <%= car.get("car_name") %>
                    </td>


                    <!-- MODEL -->

                    <td>
                        <%= car.get("model") %>
                    </td>


                    <!-- CAR TYPE -->

                    <td>
                        <%= car.get("car_type") %>
                    </td>


                    <!-- RENT -->

                    <td class="amount">
                        ₹<%= car.get("rent_per_day") %>
                    </td>


                    <!-- STATUS -->

                    <td>

<%
            String status =
                String.valueOf(car.get("status"));

            if ("Available".equalsIgnoreCase(status)) {
%>

                        <span class="available">
                            Available
                        </span>

<%
            } else {
%>

                        <span class="unavailable">
                            <%= status %>
                        </span>

<%
            }
%>

                    </td>


                    <!-- ACTION -->

                 <td>

    <a
        href="${pageContext.request.contextPath}/EditCarServlet?car_id=<%= car.get("car_id") %>"
        class="edit-btn">
        Edit
    </a>

    <a
        href="${pageContext.request.contextPath}/DeleteCarServlet?car_id=<%= car.get("car_id") %>"
        class="delete-btn"
        onclick="return confirm('Are you sure you want to delete this car?');">
        Delete
    </a>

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

        <div class="empty">

            <h2>
                No Cars Found
            </h2>

            <p>
                There are currently no cars in the system.
            </p>

        </div>

<%
    }
%>

    </div>


    <!-- BACK -->

    <div style="text-align:center;">

        <a
            href="AdminDashboard.jsp"
            class="back-btn">

            ← Back to Dashboard

        </a>

    </div>

</div>


<!-- ================= FOOTER ================= -->

<footer>

    ©️ 2026 Car Rental System | Admin Panel

</footer>


</body>

</html>