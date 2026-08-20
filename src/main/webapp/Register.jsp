<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Register | Car Rental System</title>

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
            gap: 28px;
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

        /* ================= SECTION ================= */

        .register-section {

            min-height: calc(100vh - 75px);

            display: flex;
            justify-content: center;
            align-items: center;

            padding: 45px 20px;
        }

        /* ================= CONTAINER ================= */

        .register-container {

            width: 100%;
            max-width: 500px;

            background: white;

            padding: 40px;

            border-radius: 16px;

            box-shadow:
                0 10px 30px rgba(15,23,42,0.12);
        }

        /* ================= TITLE ================= */

        .register-title {

            text-align: center;
            margin-bottom: 30px;
        }

        .register-icon {

            font-size: 48px;
            margin-bottom: 10px;
        }

        .register-title h1 {

            color: #0f172a;
            font-size: 30px;
            margin-bottom: 8px;
        }

        .register-title p {

            color: #64748b;
            font-size: 14px;
        }

        /* ================= FORM ================= */

        .form-group {

            margin-bottom: 18px;
        }

        .form-group label {

            display: block;

            color: #334155;

            font-size: 14px;

            font-weight: bold;

            margin-bottom: 8px;
        }

        .form-group input {

            width: 100%;

            padding: 13px 15px;

            border: 1px solid #cbd5e1;

            border-radius: 8px;

            outline: none;

            font-size: 14px;

            transition: 0.3s;
        }

        .form-group input:focus {

            border-color: #38bdf8;

            box-shadow:
                0 0 0 3px rgba(56,189,248,0.12);
        }

        /* ================= REGISTER BUTTON ================= */

        .register-btn {

            width: 100%;

            border: none;

            background: #38bdf8;

            color: #0f172a;

            padding: 14px;

            border-radius: 30px;

            font-size: 16px;

            font-weight: bold;

            cursor: pointer;

            margin-top: 8px;

            transition: 0.3s;
        }

        .register-btn:hover {

            background: #0ea5e9;

            color: white;

            transform: translateY(-2px);
        }

        /* ================= LOGIN LINK ================= */

        .login-link {

            text-align: center;

            margin-top: 22px;

            font-size: 14px;

            color: #64748b;
        }

        .login-link a {

            color: #2563eb;

            text-decoration: none;

            font-weight: bold;
        }

        .login-link a:hover {

            text-decoration: underline;
        }

        /* ================= INFO ================= */

        .info {

            margin-top: 22px;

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

                flex-wrap: wrap;

                justify-content: center;
            }

            .register-container {

                padding: 25px;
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

        <a href="index.jsp">
            Home
        </a>

        <a href="CarServlet">
            Cars
        </a>

        <a href="About.jsp">
            About Us
        </a>

        <a href="Contact.jsp">
            Contact Us
        </a>

        <a href="Login.jsp">
            Customer Login
        </a>

        <a href="AdminLogin.jsp">
            Admin Login
        </a>

    </div>

</nav>


<!-- ================= REGISTRATION ================= -->

<section class="register-section">

    <div class="register-container">


        <div class="register-title">

            <div class="register-icon">
                👤
            </div>

            <h1>
                Create Account
            </h1>

            <p>
                Register to book your favorite cars.
            </p>

        </div>


        <!-- ================= FORM ================= -->

        <form action="RegisterServlet"
              method="post">


            <!-- NAME -->

            <div class="form-group">

                <label>
                    Full Name
                </label>

                <input
                    type="text"
                    name="name"
                    placeholder="Enter your full name"
                    maxlength="100"
                    required>

            </div>


            <!-- EMAIL -->

            <div class="form-group">

                <label>
                    Email Address
                </label>

                <input
                    type="email"
                    name="email"
                    placeholder="Enter your email"
                    maxlength="100"
                    required>

            </div>


            <!-- PHONE -->

            <div class="form-group">

                <label>
                    Phone Number
                </label>

                <input
                    type="tel"
                    name="phone"
                    placeholder="Enter your phone number"
                    maxlength="15"
                    required>

            </div>


            <!-- PASSWORD -->

            <div class="form-group">

                <label>
                    Password
                </label>

                <input
                    type="password"
                    name="password"
                    placeholder="Create a password"
                    minlength="4"
                    maxlength="100"
                    required>

            </div>


            <!-- BUTTON -->

            <button
                type="submit"
                class="register-btn">

                ✓ Create Account

            </button>

        </form>


        <!-- LOGIN -->

        <div class="login-link">

            Already have an account?

            <a href="Login.jsp">
                Customer Login
            </a>

        </div>


        <!-- INFO -->

        <div class="info">

            <b>Note:</b>

            Use a valid email address because it will
            be used for your customer account and
            booking information.

        </div>

    </div>

</section>


<!-- ================= FOOTER ================= -->

<footer>

    ©️ 2026 Car Rental System | All Rights Reserved

</footer>


</body>

</html>