package com.carrental.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.carrental.dao.DBConnection;

@WebServlet("/CancelBookingServlet")
public class CancelBookingServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // =========================
        // CHECK CUSTOMER LOGIN
        // =========================

        HttpSession session =
                request.getSession(false);

        if (session == null ||
            session.getAttribute("customer_id") == null) {

            response.sendRedirect("Login.jsp");

            return;
        }


        // =========================
        // GET CUSTOMER ID
        // =========================

        int customerId =
                (Integer) session.getAttribute("customer_id");


        // =========================
        // GET BOOKING ID
        // =========================

        String bookingId =
                request.getParameter("booking_id");


        if (bookingId == null ||
            bookingId.trim().isEmpty()) {

            response.setContentType(
                "text/html;charset=UTF-8"
            );

            response.getWriter().println(
                "<h2>Booking ID is missing!</h2>"
            );

            response.getWriter().println(
                "<a href='BookingHistoryServlet'>"
                + "Back to Booking History"
                + "</a>"
            );

            return;
        }


        // =========================
        // CONVERT BOOKING ID
        // =========================

        int bookingIdValue;

        try {

            bookingIdValue =
                    Integer.parseInt(
                        bookingId.trim()
                    );

        } catch (NumberFormatException e) {

            response.setContentType(
                "text/html;charset=UTF-8"
            );

            response.getWriter().println(
                "<h2>Invalid Booking ID!</h2>"
            );

            response.getWriter().println(
                "<a href='BookingHistoryServlet'>"
                + "Back to Booking History"
                + "</a>"
            );

            return;
        }


        // =========================
        // CANCEL BOOKING
        // =========================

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


            /*
             * Cancel only:
             *
             * 1. The selected booking
             * 2. Belonging to logged-in customer
             * 3. Currently having Booked status
             */

            String sql =
                    "UPDATE Booking "
                    + "SET status='Cancelled' "
                    + "WHERE booking_id=? "
                    + "AND customer_id=? "
                    + "AND status='Booked'";


            try (PreparedStatement stmt =
                    con.prepareStatement(sql)) {


                stmt.setInt(
                    1,
                    bookingIdValue
                );


                stmt.setInt(
                    2,
                    customerId
                );


                int rows =
                        stmt.executeUpdate();


                // =========================
                // CHECK RESULT
                // =========================

                if (rows > 0) {

                    response.sendRedirect(
                        "BookingHistoryServlet"
                    );

                } else {

                    response.setContentType(
                        "text/html;charset=UTF-8"
                    );


                    response.getWriter().println(
                        "<h2>Unable to cancel booking</h2>"
                    );


                    response.getWriter().println(
                        "<p>"
                        + "The booking may already be cancelled, "
                        + "does not exist, or does not belong "
                        + "to your account."
                        + "</p>"
                    );


                    response.getWriter().println(
                        "<a href='BookingHistoryServlet'>"
                        + "Back to Booking History"
                        + "</a>"
                    );
                }

            } finally {

                con.close();
            }


        } catch (Exception e) {

            e.printStackTrace();


            response.setContentType(
                "text/html;charset=UTF-8"
            );


            response.getWriter().println(
                "<h2>Cancel Booking Error</h2>"
            );


            response.getWriter().println(
                "<p><b>Error:</b> "
                + e.getMessage()
                + "</p>"
            );


            response.getWriter().println(
                "<a href='BookingHistoryServlet'>"
                + "Back to Booking History"
                + "</a>"
            );
        }
    }
}