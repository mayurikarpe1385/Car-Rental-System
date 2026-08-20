package com.carrental.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.time.LocalDate;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.carrental.dao.DBConnection;

@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        String bookingId =
                request.getParameter("booking_id");

        String amount =
                request.getParameter("amount");

        String paymentMethod =
                request.getParameter("payment_method");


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
            // INSERT PAYMENT
            // =========================

            String sql =
                    "INSERT INTO Payment "
                    + "(booking_id, amount, payment_date, "
                    + "payment_status, payment_method) "
                    + "VALUES (?, ?, ?, ?, ?)";


            PreparedStatement ps =
                    con.prepareStatement(sql);


            ps.setInt(
                1,
                Integer.parseInt(bookingId)
            );


            ps.setDouble(
                2,
                Double.parseDouble(amount)
            );


            ps.setDate(
                3,
                java.sql.Date.valueOf(
                    LocalDate.now()
                )
            );


            // Payment is recorded as Paid
            ps.setString(
                4,
                "Paid"
            );


            // UPI / Cash / Card
            ps.setString(
                5,
                paymentMethod
            );


            int result =
                    ps.executeUpdate();


            ps.close();
            con.close();


            // =========================
            // PAYMENT SUCCESS
            // =========================

            if (result > 0) {

                response.sendRedirect(
                    "BookingHistoryServlet"
                );

            } else {

                response.getWriter().println(
                    "<h2>Payment Failed</h2>"
                );
            }


        } catch (Exception e) {

            e.printStackTrace();


            response.setContentType(
                "text/html;charset=UTF-8"
            );


            response.getWriter().println(
                "<h2>Payment Error</h2>"
            );


            response.getWriter().println(
                "<p><b>Error:</b> "
                + e.getMessage()
                + "</p>"
            );
        }
    }
}