package com.carrental.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.carrental.dao.DBConnection;

@WebServlet("/AdminReportsServlet")
public class AdminReportsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // =========================
        // CHECK ADMIN LOGIN
        // =========================

        HttpSession session =
                request.getSession(false);

        if (session == null ||
            session.getAttribute("admin_id") == null) {

            response.sendRedirect("AdminLogin.jsp");

            return;
        }


        try {

            Connection con =
                    DBConnection.getConnection();


            if (con == null) {

                response.setContentType(
                        "text/html;charset=UTF-8"
                );

                response.getWriter().println(
                    "<h2>Database connection failed!</h2>"
                );

                return;
            }


            // =========================
            // TOTAL BOOKINGS
            // =========================

            int totalBookings = 0;

            String bookingSQL =
                    "SELECT COUNT(*) FROM Booking";

            PreparedStatement bookingStmt =
                    con.prepareStatement(bookingSQL);

            ResultSet bookingRs =
                    bookingStmt.executeQuery();

            if (bookingRs.next()) {

                totalBookings =
                        bookingRs.getInt(1);
            }

            bookingRs.close();
            bookingStmt.close();


            // =========================
            // ACTIVE BOOKINGS
            // =========================

            int activeBookings = 0;

            String activeSQL =
                    "SELECT COUNT(*) "
                    + "FROM Booking "
                    + "WHERE status='Booked'";

            PreparedStatement activeStmt =
                    con.prepareStatement(activeSQL);

            ResultSet activeRs =
                    activeStmt.executeQuery();

            if (activeRs.next()) {

                activeBookings =
                        activeRs.getInt(1);
            }

            activeRs.close();
            activeStmt.close();


            // =========================
            // CANCELLED BOOKINGS
            // =========================

            int cancelledBookings = 0;

            String cancelledSQL =
                    "SELECT COUNT(*) "
                    + "FROM Booking "
                    + "WHERE status='Cancelled'";

            PreparedStatement cancelledStmt =
                    con.prepareStatement(cancelledSQL);

            ResultSet cancelledRs =
                    cancelledStmt.executeQuery();

            if (cancelledRs.next()) {

                cancelledBookings =
                        cancelledRs.getInt(1);
            }

            cancelledRs.close();
            cancelledStmt.close();


            // =========================
            // TOTAL REVENUE
            // =========================

            double totalRevenue = 0;

            String revenueSQL =
                    "SELECT COALESCE(SUM(total_amount), 0) "
                    + "FROM Booking "
                    + "WHERE status='Booked'";

            PreparedStatement revenueStmt =
                    con.prepareStatement(revenueSQL);

            ResultSet revenueRs =
                    revenueStmt.executeQuery();

            if (revenueRs.next()) {

                totalRevenue =
                        revenueRs.getDouble(1);
            }

            revenueRs.close();
            revenueStmt.close();


            // =========================
            // TOTAL PAYMENTS
            // =========================

            int totalPayments = 0;

            String paymentSQL =
                    "SELECT COUNT(*) FROM Payment";

            PreparedStatement paymentStmt =
                    con.prepareStatement(paymentSQL);

            ResultSet paymentRs =
                    paymentStmt.executeQuery();

            if (paymentRs.next()) {

                totalPayments =
                        paymentRs.getInt(1);
            }

            paymentRs.close();
            paymentStmt.close();


            // =========================
            // PAID PAYMENTS
            // =========================

            int paidPayments = 0;

            String paidSQL =
                    "SELECT COUNT(*) "
                    + "FROM Payment "
                    + "WHERE payment_status='Paid'";

            PreparedStatement paidStmt =
                    con.prepareStatement(paidSQL);

            ResultSet paidRs =
                    paidStmt.executeQuery();

            if (paidRs.next()) {

                paidPayments =
                        paidRs.getInt(1);
            }

            paidRs.close();
            paidStmt.close();


            // =========================
            // PENDING PAYMENTS
            // =========================

            int pendingPayments = 0;

            String pendingSQL =
                    "SELECT COUNT(*) "
                    + "FROM Payment "
                    + "WHERE payment_status='Pending'";

            PreparedStatement pendingStmt =
                    con.prepareStatement(pendingSQL);

            ResultSet pendingRs =
                    pendingStmt.executeQuery();

            if (pendingRs.next()) {

                pendingPayments =
                        pendingRs.getInt(1);
            }

            pendingRs.close();
            pendingStmt.close();


            // =========================
            // TOTAL CARS
            // =========================

            int totalCars = 0;

            String carSQL =
                    "SELECT COUNT(*) FROM Car";

            PreparedStatement carStmt =
                    con.prepareStatement(carSQL);

            ResultSet carRs =
                    carStmt.executeQuery();

            if (carRs.next()) {

                totalCars =
                        carRs.getInt(1);
            }

            carRs.close();
            carStmt.close();


            // =========================
            // SEND DATA TO JSP
            // =========================

            request.setAttribute(
                    "totalBookings",
                    totalBookings
            );

            request.setAttribute(
                    "activeBookings",
                    activeBookings
            );

            request.setAttribute(
                    "cancelledBookings",
                    cancelledBookings
            );

            request.setAttribute(
                    "totalRevenue",
                    totalRevenue
            );

            request.setAttribute(
                    "totalPayments",
                    totalPayments
            );

            request.setAttribute(
                    "paidPayments",
                    paidPayments
            );

            request.setAttribute(
                    "pendingPayments",
                    pendingPayments
            );

            request.setAttribute(
                    "totalCars",
                    totalCars
            );


            con.close();


            // =========================
            // OPEN REPORT PAGE
            // =========================

            request.getRequestDispatcher(
                    "AdminReports.jsp"
            ).forward(request, response);


        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType(
                    "text/html;charset=UTF-8"
            );

            response.getWriter().println(
                    "<h2>Admin Report Error</h2>"
            );

            response.getWriter().println(
                    "<p><b>Error:</b> "
                    + e.getMessage()
                    + "</p>"
            );
        }
    }
}