<!DOCTYPE html>
<html>
<head>

    <title>Car Rental System</title>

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

            box-shadow: 0 0 8px rgba(56,189,248,0.5);
        }



        /* ================= HERO ================= */

        .hero {

            min-height: 555px;

            display: flex;

            justify-content: center;

            align-items: center;

            text-align: center;

            padding: 50px 20px;

            position: relative;

            overflow: hidden;


            background:

                linear-gradient(
                    rgba(15,23,42,0.90),
                    rgba(30,64,175,0.82)
                ),

                url("https://images.unsplash.com/photo-1503376780353-7e6692767b70?auto=format&fit=crop&w=1600&q=85");

            background-size: cover;

            background-position: center;
        }


        /* Decorative glow */

        .hero::before {

            content: "";

            position: absolute;

            width: 300px;
            height: 300px;

            border-radius: 50%;

            background: rgba(56,189,248,0.08);

            top: -150px;
            right: -80px;
        }


        .hero-content {

            color: white;

            max-width: 780px;

            position: relative;

            z-index: 2;
        }


        /* Small title */

        .hero-label {

            display: inline-block;

            color: #38bdf8;

            border: 1px solid rgba(56,189,248,0.45);

            background: rgba(56,189,248,0.08);

            padding: 8px 18px;

            border-radius: 30px;

            font-size: 12px;

            font-weight: bold;

            letter-spacing: 1.5px;

            margin-bottom: 20px;

            text-transform: uppercase;
        }


        /* ================= MAIN HERO HEADING ================= */

        .hero h1 {

            font-size: 54px;

            margin-bottom: 20px;

            letter-spacing: 1px;

            line-height: 1.15;

            color: white;

            text-shadow:
                0 3px 12px rgba(0,0,0,0.3);
        }


        .hero h1 span {

            color: white;

            text-shadow: none;
        }


        .hero p {

            font-size: 19px;

            margin: 0 auto 35px;

            line-height: 1.7;

            color: #e2e8f0;

            max-width: 680px;
        }



        /* ================= BUTTON ================= */

        .btn {

            display: inline-flex;

            align-items: center;

            gap: 9px;

            background: #38bdf8;

            color: #0f172a;

            padding: 15px 32px;

            border-radius: 30px;

            text-decoration: none;

            font-size: 17px;

            font-weight: bold;

            transition: 0.3s;

            box-shadow:
                0 6px 18px rgba(56,189,248,0.35);
        }


        .btn:hover {

            background: #0ea5e9;

            color: white;

            transform: translateY(-4px);

            box-shadow:
                0 10px 25px rgba(56,189,248,0.45);
        }



        /* ================= STATS ================= */

        .stats {

            background: white;

            width: 82%;

            max-width: 950px;

            margin: -35px auto 0;

            position: relative;

            z-index: 5;

            border-radius: 12px;

            padding: 24px 20px;

            display: flex;

            justify-content: center;

            align-items: center;

            gap: 70px;

            flex-wrap: wrap;

            box-shadow:
                0 10px 30px rgba(15,23,42,0.12);
        }


        .stat {

            text-align: center;

            min-width: 120px;
        }


        .stat h3 {

            color: #2563eb;

            font-size: 25px;

            margin-bottom: 5px;
        }


        .stat p {

            color: #64748b;

            font-size: 13px;
        }



        /* ================= FEATURES ================= */

        .features {

            padding: 85px 60px 70px;

            text-align: center;

            background: #f8fafc;
        }


        /* Small section label */

        .section-label {

            color: #2563eb;

            font-size: 12px;

            font-weight: bold;

            letter-spacing: 2px;

            text-transform: uppercase;

            margin-bottom: 9px;
        }


        /* ================= FEATURES HEADING ================= */

        .features h2 {

            font-size: 35px;

            margin-bottom: 12px;

            color: #0f172a;
        }


        .features h2 span {

            color: #0f172a;
        }


        .features-subtitle {

            color: #64748b;

            font-size: 15px;

            max-width: 600px;

            margin: 0 auto 45px;

            line-height: 1.7;
        }


        .cards {

            display: flex;

            justify-content: center;

            gap: 30px;

            flex-wrap: wrap;
        }



        /* ================= CARD ================= */

        .card {

            background: white;

            width: 300px;

            padding: 0 0 30px;

            border-radius: 15px;

            overflow: hidden;

            box-shadow:
                0 8px 25px rgba(15,23,42,0.10);

            transition: 0.35s;

            border-top: 4px solid #38bdf8;

            position: relative;
        }


        .card:hover {

            transform: translateY(-10px);

            box-shadow:
                0 18px 40px rgba(15,23,42,0.16);
        }



        /* ================= CARD IMAGE ================= */

        .card-image {

            width: 100%;

            height: 165px;

            overflow: hidden;

            position: relative;
        }


        .card-image img {

            width: 100%;

            height: 100%;

            object-fit: cover;

            transition: 0.5s;
        }


        .card:hover .card-image img {

            transform: scale(1.07);
        }


        .card-image::after {

            content: "";

            position: absolute;

            left: 0;
            right: 0;
            bottom: 0;

            height: 60px;

            background:
                linear-gradient(
                    transparent,
                    rgba(15,23,42,0.35)
                );
        }



        /* ================= CARD CONTENT ================= */

        .card-content {

            padding: 0 25px 5px;
        }



        /* ================= CARD ICON ================= */

        .card-icon {

            width: 56px;
            height: 56px;

            margin: -28px auto 18px;

            position: relative;

            z-index: 2;

            display: flex;

            align-items: center;

            justify-content: center;

            background: white;

            border-radius: 50%;

            font-size: 24px;

            color: #2563eb;

            box-shadow:
                0 5px 16px rgba(15,23,42,0.15);

            transition: 0.3s;
        }


        .card:hover .card-icon {

            background: #2563eb;

            color: white;

            transform: scale(1.1);

            box-shadow:
                0 8px 20px rgba(37,99,235,0.3);
        }



        /* ================= CARD HEADING ================= */

        .card h3 {

            margin-bottom: 12px;

            color: #0f172a;

            font-size: 20px;
        }


        .card p {

            color: #64748b;

            line-height: 1.6;

            font-size: 15px;
        }



        /* ================= CTA ================= */

        .cta {

            background:
                linear-gradient(
                    135deg,
                    #0f172a,
                    #1e3a8a
                );

            text-align: center;

            padding: 70px 20px;

            color: white;
        }


        .cta h2 {

            font-size: 34px;

            margin-bottom: 12px;

            color: white;
        }


        .cta p {

            color: #cbd5e1;

            margin-bottom: 25px;

            font-size: 15px;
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

        @media(max-width: 768px) {

            .navbar {

                padding: 18px 25px;

                flex-direction: column;

                gap: 15px;
            }


            .nav-links a {

                margin-left: 10px;

                margin-right: 10px;
            }


            .hero {

                min-height: 530px;
            }


            .hero h1 {

                font-size: 39px;
            }


            .hero p {

                font-size: 17px;
            }


            .stats {

                width: 90%;

                gap: 25px;
            }


            .features {

                padding: 65px 20px;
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


            <a href="index.jsp" class="active">
                Home
            </a>


            <a href="CarServlet">
                Cars
            </a>
            
            <a href="Register.jsp">
            Register
            </a>
            
               <a href="AdminLogin.jsp">
               Admin Login
               </a>
               
               <a href="Login.jsp">
               Customer Login
               </a>

            <a href="About.jsp">
                About
            </a>


            <a href="contact.jsp">
                Contact
            </a>


        </div>

    </nav>



    <!-- ================= HERO ================= -->

    <section class="hero">

        <div class="hero-content">


            <div class="hero-label">

                Trusted Car Rental Service

            </div>


            <h1>

                Rent Your
                <span>Perfect Car</span>

            </h1>


            <p>

                Find reliable, comfortable and affordable
                cars for your journey. Choose your car,
                select your dates and book easily.

            </p>


            <a href="CarServlet" class="btn">

                <i class="fa-solid fa-car"></i>

                View Available Cars

            </a>

        </div>

    </section>



    <!-- ================= STATS ================= -->

    <section class="stats">


        <div class="stat">

            <h3>5+</h3>

            <p>Cars Available</p>

        </div>


        <div class="stat">

            <h3>24/7</h3>

            <p>Customer Support</p>

        </div>


        <div class="stat">

            <h3>100%</h3>

            <p>Easy Booking</p>

        </div>


        <div class="stat">

            <h3>Best</h3>

            <p>Rental Experience</p>

        </div>


    </section>



    <!-- ================= FEATURES ================= -->

    <section class="features">


        <h2>

            Why <span>Choose Us?</span>

        </h2>


        <p class="features-subtitle">

            Everything you need for a comfortable,
            convenient and reliable journey.

        </p>


        <div class="cards">


            <!-- ================= CARD 1 ================= -->

            <div class="card">


                <div class="card-image">

                    <img
                        src="https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?auto=format&fit=crop&w=800&q=80"
                        alt="Wide Range of Cars">

                </div>


                <div class="card-content">


                    <div class="card-icon">

                        <i class="fa-solid fa-car"></i>

                    </div>


                    <h3>

                        Wide Range of Cars

                    </h3>


                    <p>

                        Choose from different types of cars
                        according to your needs and preferences.

                    </p>

                </div>

            </div>



            <!-- ================= CARD 2 ================= -->

            <div class="card">


                <div class="card-image">

                    <img
                        src="https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?auto=format&fit=crop&w=800&q=80"
                        alt="Affordable Prices">

                </div>


                <div class="card-content">


                    <div class="card-icon">

                        <i class="fa-solid fa-wallet"></i>

                    </div>


                    <h3>

                        Affordable Prices

                    </h3>


                    <p>

                        Get transparent and reasonable rental
                        prices for your journey.

                    </p>

                </div>

            </div>



            <!-- ================= CARD 3 ================= -->

            <div class="card">


                <div class="card-image">

                    <img
                        src="https://images.unsplash.com/photo-1550355291-bbee04a92027?auto=format&fit=crop&w=800&q=80"
                        alt="Easy Booking">

                </div>


                <div class="card-content">


                    <div class="card-icon">

                        <i class="fa-solid fa-calendar-check"></i>

                    </div>


                    <h3>

                        Easy Booking

                    </h3>


                    <p>

                        Select your car and dates and complete
                        your booking quickly and easily.

                    </p>

                </div>

            </div>


        </div>

    </section>



    <!-- ================= CTA ================= -->

    <section class="cta">

        <h2>

            Ready to Start Your Journey?

        </h2>


        <p>

            Choose your car and make your next journey
            comfortable and memorable.

        </p>


        <a href="CarServlet" class="btn">

            <i class="fa-solid fa-car-side"></i>

            Browse Available Cars

        </a>

    </section>



    <!-- ================= FOOTER ================= -->

    <footer>

        <p>

            © 2026 Car Rental System | All Rights Reserved

        </p>

    </footer>


</body>

</html>