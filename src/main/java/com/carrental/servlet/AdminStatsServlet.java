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

@WebServlet("/AdminStatsServlet")
public class AdminStatsServlet extends HttpServlet {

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

                response.getWriter().println(
                    "<h2>Database connection failed!</h2>"
                );

                return;
            }

            // =========================
            // TOTAL CARS
            // =========================

            String carSQL =
                    "SELECT COUNT(*) FROM Car";

            PreparedStatement carStmt =
                    con.prepareStatement(carSQL);

            ResultSet carRs =
                    carStmt.executeQuery();

            int totalCars = 0;

            if (carRs.next()) {
                totalCars = carRs.getInt(1);
            }

            carRs.close();
            carStmt.close();


            // =========================
            // AVAILABLE CARS
            // =========================

            String availableSQL =
                    "SELECT COUNT(*) FROM Car "
                    + "WHERE status='Available'";

            PreparedStatement availableStmt =
                    con.prepareStatement(availableSQL);

            ResultSet availableRs =
                    availableStmt.executeQuery();

            int availableCars = 0;

            if (availableRs.next()) {
                availableCars =
                        availableRs.getInt(1);
            }

            availableRs.close();
            availableStmt.close();


            // =========================
            // TOTAL CUSTOMERS
            // =========================

            String customerSQL =
                    "SELECT COUNT(*) FROM Customer";

            PreparedStatement customerStmt =
                    con.prepareStatement(customerSQL);

            ResultSet customerRs =
                    customerStmt.executeQuery();

            int totalCustomers = 0;

            if (customerRs.next()) {
                totalCustomers =
                        customerRs.getInt(1);
            }

            customerRs.close();
            customerStmt.close();


            // =========================
            // TOTAL BOOKINGS
            // =========================

            String bookingSQL =
                    "SELECT COUNT(*) FROM Booking";

            PreparedStatement bookingStmt =
                    con.prepareStatement(bookingSQL);

            ResultSet bookingRs =
                    bookingStmt.executeQuery();

            int totalBookings = 0;

            if (bookingRs.next()) {
                totalBookings =
                        bookingRs.getInt(1);
            }

            bookingRs.close();
            bookingStmt.close();


            // =========================
            // TOTAL REVENUE
            // =========================

            String revenueSQL =
                    "SELECT COALESCE(SUM(total_amount), 0) "
                    + "FROM Booking "
                    + "WHERE status='Booked'";

            PreparedStatement revenueStmt =
                    con.prepareStatement(revenueSQL);

            ResultSet revenueRs =
                    revenueStmt.executeQuery();

            double totalRevenue = 0;

            if (revenueRs.next()) {
                totalRevenue =
                        revenueRs.getDouble(1);
            }

            revenueRs.close();
            revenueStmt.close();


            con.close();


            // =========================
            // SEND DATA TO JSP
            // =========================

            request.setAttribute(
                "totalCars",
                totalCars
            );

            request.setAttribute(
                "availableCars",
                availableCars
            );

            request.setAttribute(
                "totalCustomers",
                totalCustomers
            );

            request.setAttribute(
                "totalBookings",
                totalBookings
            );

            request.setAttribute(
                "totalRevenue",
                totalRevenue
            );


            // =========================
            // OPEN DASHBOARD
            // =========================

            request.getRequestDispatcher(
                "AdminDashboard.jsp"
            ).forward(request, response);


        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println(
                "<h2>Admin Statistics Error</h2>"
            );

            response.getWriter().println(
                "<p><b>Error:</b> "
                + e.getMessage()
                + "</p>"
            );
        }
    }
}