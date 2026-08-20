<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        Contact Us | Car Rental System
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

            white-space: nowrap;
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

            padding: 9px 4px;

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


        /* ACTIVE */

        .nav-links a.active {

            color: #38bdf8;

            font-weight: bold;
        }


        .nav-links a.active::after {

            width: 100%;
        }


        /* =========================
           CONTACT SECTION
           ========================= */

        .contact-section {

            padding: 55px 20px 70px;

            min-height: calc(100vh - 75px);
        }


        .container {

            max-width: 1100px;

            margin: auto;
        }


        /* =========================
           PAGE TITLE
           ========================= */

        .page-title {

            text-align: center;

            margin-bottom: 40px;
        }


        .page-title-icon {

            width: 75px;

            height: 75px;

            margin: 0 auto 15px;

            background: #e0f2fe;

            border-radius: 50%;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 38px;

            box-shadow:
                0 5px 15px rgba(15,23,42,0.08);
        }


        .page-title h1 {

            color: #0f172a;

            font-size: 34px;

            margin-bottom: 10px;
        }


        .page-title p {

            color: #64748b;

            font-size: 15px;

            line-height: 1.6;
        }


        /* =========================
           CONTACT INFO GRID
           ========================= */

        .contact-info-grid {

            display: grid;

            grid-template-columns:
                repeat(3, 1fr);

            gap: 22px;

            margin-bottom: 35px;
        }


        .contact-card {

            background: white;

            padding: 28px 20px;

            border-radius: 15px;

            text-align: center;

            box-shadow:
                0 8px 25px rgba(15,23,42,0.10);

            transition: 0.3s;

            border-top:
                3px solid transparent;
        }


        .contact-card:hover {

            transform: translateY(-6px);

            border-top-color: #38bdf8;

            box-shadow:
                0 12px 30px rgba(15,23,42,0.15);
        }


        .contact-icon {

            width: 65px;

            height: 65px;

            margin: 0 auto 15px;

            background: #eff6ff;

            border-radius: 50%;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 29px;
        }


        .contact-card h3 {

            color: #0f172a;

            font-size: 18px;

            margin-bottom: 9px;
        }


        .contact-card p {

            color: #64748b;

            font-size: 13px;

            line-height: 1.6;
        }


        .contact-card strong {

            color: #2563eb;

            display: block;

            margin-top: 6px;

            font-size: 14px;
        }


        /* =========================
           MAIN CONTACT BOX
           ========================= */

        .contact-box {

            background: white;

            border-radius: 16px;

            padding: 40px;

            box-shadow:
                0 10px 30px rgba(15,23,42,0.10);

            display: grid;

            grid-template-columns: 1fr 1fr;

            gap: 45px;
        }


        /* =========================
           LEFT INFORMATION
           ========================= */

        .contact-left h2 {

            color: #0f172a;

            font-size: 26px;

            margin-bottom: 12px;
        }


        .contact-left > p {

            color: #64748b;

            font-size: 14px;

            line-height: 1.7;

            margin-bottom: 25px;
        }


        /* =========================
           SUPPORT BOX
           ========================= */

        .support-box {

            background: #eff6ff;

            border-left:
                4px solid #38bdf8;

            padding: 18px;

            border-radius: 8px;

            margin-bottom: 20px;
        }


        .support-box h3 {

            color: #0f172a;

            font-size: 16px;

            margin-bottom: 7px;
        }


        .support-box p {

            color: #475569;

            font-size: 13px;

            line-height: 1.6;
        }


        /* =========================
           QUICK CONTACT
           ========================= */

        .quick-contact {

            display: flex;

            align-items: center;

            gap: 14px;

            padding: 13px 0;

            border-bottom:
                1px solid #e2e8f0;
        }


        .quick-contact:last-child {

            border-bottom: none;
        }


        .quick-icon {

            width: 40px;

            height: 40px;

            background: #e0f2fe;

            color: #0369a1;

            border-radius: 8px;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 18px;

            flex-shrink: 0;
        }


        .quick-contact h4 {

            color: #334155;

            font-size: 14px;

            margin-bottom: 3px;
        }


        .quick-contact span {

            color: #64748b;

            font-size: 13px;
        }


        /* =========================
           FORM
           ========================= */

        .contact-form h2 {

            color: #0f172a;

            font-size: 26px;

            margin-bottom: 20px;
        }


        .form-group {

            margin-bottom: 17px;
        }


        .form-group label {

            display: block;

            color: #334155;

            font-size: 14px;

            font-weight: bold;

            margin-bottom: 7px;
        }


        .form-group input,
        .form-group textarea {

            width: 100%;

            padding: 12px 14px;

            border:
                1px solid #cbd5e1;

            border-radius: 8px;

            outline: none;

            font-family: Arial, sans-serif;

            font-size: 14px;

            transition: 0.3s;
        }


        .form-group input:focus,
        .form-group textarea:focus {

            border-color: #38bdf8;

            box-shadow:
                0 0 0 3px rgba(56,189,248,0.12);
        }


        .form-group textarea {

            height: 125px;

            resize: vertical;
        }


        /* =========================
           SEND BUTTON
           ========================= */

        .send-btn {

            width: 100%;

            border: none;

            background: #38bdf8;

            color: #0f172a;

            padding: 13px;

            border-radius: 30px;

            font-size: 15px;

            font-weight: bold;

            cursor: pointer;

            transition: 0.3s;
        }


        .send-btn:hover {

            background: #0ea5e9;

            color: white;

            transform: translateY(-2px);
        }


        .send-btn:active {

            transform: scale(0.98);
        }


        /* =========================
           NOTE
           ========================= */

        .form-note {

            margin-top: 12px;

            color: #94a3b8;

            font-size: 11px;

            text-align: center;

            line-height: 1.5;
        }


        /* =========================
           FAQ SECTION
           ========================= */

        .faq-title {

            text-align: center;

            margin: 45px 0 25px;
        }


        .faq-title h2 {

            color: #0f172a;

            font-size: 26px;

            margin-bottom: 8px;
        }


        .faq-title p {

            color: #64748b;

            font-size: 14px;
        }


        .faq-grid {

            display: grid;

            grid-template-columns:
                repeat(2, 1fr);

            gap: 20px;
        }


        .faq-card {

            background: white;

            padding: 22px;

            border-radius: 12px;

            box-shadow:
                0 6px 20px rgba(15,23,42,0.08);
        }


        .faq-card h3 {

            color: #334155;

            font-size: 15px;

            margin-bottom: 8px;
        }


        .faq-card h3 span {

            color: #2563eb;

            margin-right: 5px;
        }


        .faq-card p {

            color: #64748b;

            font-size: 13px;

            line-height: 1.6;
        }


        /* =========================
           BACK BUTTON
           ========================= */

        .back-section {

            text-align: center;

            margin-top: 35px;
        }


        .back-btn {

            display: inline-block;

            padding: 12px 27px;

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

            font-size: 13px;
        }


        /* =========================
           RESPONSIVE
           ========================= */

        @media(max-width: 850px) {

            .contact-info-grid {

                grid-template-columns:
                    repeat(2, 1fr);
            }


            .contact-box {

                grid-template-columns: 1fr;
            }


            .faq-grid {

                grid-template-columns: 1fr;
            }

        }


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


            .contact-section {

                padding: 40px 15px 50px;
            }


            .contact-info-grid {

                grid-template-columns: 1fr;
            }


            .contact-box {

                padding: 25px;

                gap: 30px;
            }


            .page-title h1 {

                font-size: 28px;
            }

        }

    </style>

</head>


<body>


<!-- =================================================
     NAVBAR
     ================================================= -->

<nav class="navbar">


    <div class="logo">

        🚗 Car Rental System

    </div>


    <div class="nav-links">


        <a href="index.jsp">

            Home

        </a>


        <a href="About.jsp">

            About Us

        </a>


        <a href="CarServlet">

            Cars

        </a>


        <a href="BookingHistoryServlet">

            Booking History

        </a>


        <a href="Contact.jsp"
           class="active">

            Contact Us

        </a>


        <a href="LogoutServlet">

            Logout

        </a>

    </div>

</nav>



<!-- =================================================
     CONTACT SECTION
     ================================================= -->

<section class="contact-section">


    <div class="container">


        <!-- =========================
             PAGE TITLE
             ========================= -->

        <div class="page-title">


            <div class="page-title-icon">

                📞

            </div>


            <h1>

                Contact Us

            </h1>


            <p>

                We're here to help. Get in touch with our Car Rental System team.

            </p>


        </div>



        <!-- =================================================
             CONTACT INFORMATION CARDS
             ================================================= -->

        <div class="contact-info-grid">


            <!-- PHONE -->

            <div class="contact-card">


                <div class="contact-icon">

                    📞

                </div>


                <h3>

                    Call Us

                </h3>


                <p>

                    Need quick assistance?

                </p>


                <strong>

                    +91 98765 43210

                </strong>


            </div>



            <!-- EMAIL -->

            <div class="contact-card">


                <div class="contact-icon">

                    ✉️

                </div>


                <h3>

                    Email Us

                </h3>


                <p>

                    Send us your questions anytime.

                </p>


                <strong>

                    support@carrental.com

                </strong>


            </div>



            <!-- LOCATION -->

            <div class="contact-card">


                <div class="contact-icon">

                    📍

                </div>


                <h3>

                    Visit Us

                </h3>


                <p>

                    Our rental service location

                </p>


                <strong>

                    Kolhapur, Maharashtra

                </strong>


            </div>


        </div>



        <!-- =================================================
             CONTACT BOX
             ================================================= -->

        <div class="contact-box">


            <!-- =========================
                 LEFT SIDE
                 ========================= -->

            <div class="contact-left">


                <h2>

                    Let's Connect

                </h2>


                <p>

                    Have a question about a booking, car availability,
                    payment or any other service? Our team is ready
                    to assist you.

                </p>



                <!-- SUPPORT -->

                <div class="support-box">


                    <h3>

                        💬 Customer Support

                    </h3>


                    <p>

                        Our support team can help you with booking
                        information, rental dates, payments and
                        general enquiries.

                    </p>


                </div>



                <!-- EMAIL -->

                <div class="quick-contact">


                    <div class="quick-icon">

                        ✉

                    </div>


                    <div>

                        <h4>

                            Email

                        </h4>


                        <span>

                            support@carrental.com

                        </span>

                    </div>


                </div>



                <!-- PHONE -->

                <div class="quick-contact">


                    <div class="quick-icon">

                        ☎

                    </div>


                    <div>

                        <h4>

                            Phone

                        </h4>


                        <span>

                            +91 98765 43210

                        </span>

                    </div>


                </div>



                <!-- WORKING HOURS -->

                <div class="quick-contact">


                    <div class="quick-icon">

                        🕐

                    </div>


                    <div>

                        <h4>

                            Working Hours

                        </h4>


                        <span>

                            Monday - Saturday | 9:00 AM - 6:00 PM

                        </span>

                    </div>


                </div>



                <!-- LOCATION -->

                <div class="quick-contact">


                    <div class="quick-icon">

                        📍

                    </div>


                    <div>

                        <h4>

                            Location

                        </h4>


                        <span>

                            Kolhapur, Maharashtra, India

                        </span>

                    </div>


                </div>


            </div>



            <!-- =========================
                 RIGHT SIDE FORM
                 ========================= -->

            <div class="contact-form">


                <h2>

                    Send Us a Message

                </h2>


                <form action="#" method="post">


                    <!-- NAME -->

                    <div class="form-group">

                        <label>

                            Your Name

                        </label>


                        <input
                            type="text"
                            name="name"
                            placeholder="Enter your name"
                            maxlength="50"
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



                    <!-- SUBJECT -->

                    <div class="form-group">

                        <label>

                            Subject

                        </label>


                        <input
                            type="text"
                            name="subject"
                            placeholder="Enter subject"
                            maxlength="100"
                            required>

                    </div>



                    <!-- MESSAGE -->

                    <div class="form-group">

                        <label>

                            Message

                        </label>


                        <textarea
                            name="message"
                            placeholder="Write your message here..."
                            maxlength="500"
                            required></textarea>

                    </div>



                    <!-- BUTTON -->

                    <button
                        type="submit"
                        class="send-btn">

                        ✉ Send Message

                    </button>


                    <p class="form-note">

                        We will get back to you as soon as possible.

                    </p>


                </form>


            </div>


        </div>



        <!-- =================================================
             FAQ
             ================================================= -->

        <div class="faq-title">


            <h2>

                Frequently Asked Questions

            </h2>


            <p>

                Quick answers to common questions.

            </p>


        </div>



        <div class="faq-grid">


            <!-- FAQ 1 -->

            <div class="faq-card">


                <h3>

                    <span>Q.</span>

                    How can I book a car?

                </h3>


                <p>

                    Go to the Cars section, select an available
                    vehicle, choose your pickup and return dates,
                    and complete the booking process.

                </p>


            </div>



            <!-- FAQ 2 -->

            <div class="faq-card">


                <h3>

                    <span>Q.</span>

                    Can I cancel my booking?

                </h3>


                <p>

                    Yes. You can cancel an active booking from
                    your Booking History section.

                </p>


            </div>



            <!-- FAQ 3 -->

            <div class="faq-card">


                <h3>

                    <span>Q.</span>

                    How can I check my booking?

                </h3>


                <p>

                    Open Booking History after logging in to view
                    your booking and payment information.

                </p>


            </div>



            <!-- FAQ 4 -->

            <div class="faq-card">


                <h3>

                    <span>Q.</span>

                    How can I contact support?

                </h3>


                <p>

                    You can contact our team using the phone number
                    or email address displayed on this page.

                </p>


            </div>


        </div>



        <!-- =========================
             BACK BUTTON
             ========================= -->

        <div class="back-section">


            <a href="index.jsp"
               class="back-btn">

                ← Back to Home

            </a>


        </div>


    </div>

</section>



<!-- =================================================
     FOOTER
     ================================================= -->

<footer>

    ©️ 2026 Car Rental System | All Rights Reserved

</footer>


</body>

</html>