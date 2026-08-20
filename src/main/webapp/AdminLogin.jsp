<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Admin Login | Car Rental System</title>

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

            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* ================= LOGIN CONTAINER ================= */

        .login-container {

            width: 100%;

            max-width: 430px;

            background: white;

            padding: 40px;

            border-radius: 16px;

            box-shadow:
                0 10px 30px rgba(15,23,42,0.15);
        }

        /* ================= TITLE ================= */

        .title {

            text-align: center;

            margin-bottom: 30px;
        }

        .title-icon {

            font-size: 45px;

            margin-bottom: 12px;
        }

        .title h1 {

            color: #0f172a;

            font-size: 28px;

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

            font-size: 14px;

            font-weight: bold;

            color: #334155;

            margin-bottom: 8px;
        }

        .form-group input {

            width: 100%;

            padding: 13px 15px;

            border: 1px solid #cbd5e1;

            border-radius: 8px;

            font-size: 14px;

            outline: none;
        }

        .form-group input:focus {

            border-color: #38bdf8;

            box-shadow:
                0 0 0 3px rgba(56,189,248,0.12);
        }

        /* ================= BUTTON ================= */

        .login-btn {

            width: 100%;

            padding: 14px;

            border: none;

            border-radius: 30px;

            background: #38bdf8;

            color: #0f172a;

            font-size: 16px;

            font-weight: bold;

            cursor: pointer;

            transition: 0.3s;

            margin-top: 5px;
        }

        .login-btn:hover {

            background: #0ea5e9;

            color: white;

            transform: translateY(-2px);
        }

        /* ================= BACK LINK ================= */

        .back-link {

            display: block;

            text-align: center;

            margin-top: 20px;

            color: #2563eb;

            text-decoration: none;

            font-size: 14px;
        }

        .back-link:hover {

            text-decoration: underline;
        }

    </style>

</head>

<body>


<!-- ================= ADMIN LOGIN ================= -->

<div class="login-container">


    <div class="title">

        <div class="title-icon">
            🔐
        </div>

        <h1>
            Admin Login
        </h1>

        <p>
            Login to manage the Car Rental System
        </p>

    </div>


    <!-- ================= FORM ================= -->

    <form action="AdminLoginServlet" method="post">


        <!-- Username -->

        <div class="form-group">

            <label>
                Username
            </label>

            <input
                type="text"
                name="username"
                placeholder="Enter admin username"
                required>

        </div>


        <!-- Password -->

        <div class="form-group">

            <label>
                Password
            </label>

            <input
                type="password"
                name="password"
                placeholder="Enter admin password"
                required>

        </div>


        <!-- Login -->

        <button
            type="submit"
            class="login-btn">

            Login as Admin

        </button>

    </form>


    <a href="Login.jsp"
       class="back-link">

        ← Back to Customer Login

    </a>

</div>


</body>

</html>