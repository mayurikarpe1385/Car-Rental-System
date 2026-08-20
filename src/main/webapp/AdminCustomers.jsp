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

    List<Map<String, Object>> customers =
        (List<Map<String, Object>>)
        request.getAttribute("customers");
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Customers | Admin</title>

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

        /* ================= CONTAINER ================= */

        .container {
            max-width: 1100px;

            margin: 50px auto;

            padding: 20px;
        }

        .title {
            text-align: center;

            margin-bottom: 35px;
        }

        .title h1 {
            color: #0f172a;

            font-size: 32px;

            margin-bottom: 8px;
        }

        .title p {
            color: #64748b;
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
        }

        th {
            background: #0f172a;

            color: white;

            padding: 14px;

            text-align: left;
        }

        td {
            padding: 14px;

            border-bottom:
                1px solid #e2e8f0;
        }

        tr:hover {
            background: #f8fafc;
        }

        .id {
            color: #2563eb;

            font-weight: bold;
        }

        .empty {
            text-align: center;

            padding: 50px;

            color: #64748b;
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

    <div class="title">

        <h1>
            Registered Customers
        </h1>

        <p>
            View all customers registered in the system.
        </p>

    </div>


    <div class="table-box">

<%
    if (customers != null && !customers.isEmpty()) {
%>

        <table>

            <thead>

                <tr>

                    <th>
                        Customer ID
                    </th>

                    <th>
                        Name
                    </th>

                    <th>
                        Email
                    </th>

                    <th>
                        Phone
                    </th>

                </tr>

            </thead>


            <tbody>

<%
        for (Map<String, Object> customer : customers) {
%>

                <tr>

                    <td class="id">
                        <%= customer.get("customer_id") %>
                    </td>

                    <td>
                        <%= customer.get("name") %>
                    </td>

                    <td>
                        <%= customer.get("email") %>
                    </td>

                    <td>
                        <%= customer.get("phone") %>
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
                No Customers Found
            </h2>

            <p>
                There are currently no registered customers.
            </p>

        </div>

<%
    }
%>

    </div>


    <div style="text-align:center;">

        <a href="AdminDashboard.jsp"
           class="back-btn">

            ← Back to Dashboard

        </a>

    </div>

</div>


<!-- ================= FOOTER ================= -->

<footer>

    © 2026 Car Rental System | Admin Panel

</footer>


</body>

</html>