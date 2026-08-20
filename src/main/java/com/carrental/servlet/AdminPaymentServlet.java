package com.carrental.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.carrental.dao.DBConnection;

@WebServlet("/AdminPaymentServlet")
public class AdminPaymentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        List<Map<String, Object>> payments =
                new ArrayList<>();

        try {

            // =========================
            // DATABASE CONNECTION
            // =========================

            Connection con =
                    DBConnection.getConnection();


            if (con == null) {

                response.getWriter().println(
                    "<h2>Database connection failed!</h2>"
                );

                return;
            }


            // =========================
            // GET PAYMENT RECORDS
            // =========================

            String sql =
                    "SELECT payment_id, "
                    + "booking_id, "
                    + "amount, "
                    + "payment_date, "
                    + "payment_status, "
                    + "payment_method "
                    + "FROM Payment "
                    + "ORDER BY payment_id ASC";


            PreparedStatement ps =
                    con.prepareStatement(sql);


            ResultSet rs =
                    ps.executeQuery();


            // =========================
            // READ PAYMENT DATA
            // =========================

            while (rs.next()) {

                Map<String, Object> payment =
                        new HashMap<>();


                payment.put(
                    "payment_id",
                    rs.getInt("payment_id")
                );


                payment.put(
                    "booking_id",
                    rs.getInt("booking_id")
                );


                payment.put(
                    "amount",
                    rs.getDouble("amount")
                );


                payment.put(
                    "payment_date",
                    rs.getDate("payment_date")
                );


                payment.put(
                    "payment_status",
                    rs.getString("payment_status")
                );


                // =========================
                // PAYMENT METHOD
                // =========================

                payment.put(
                    "payment_method",
                    rs.getString("payment_method")
                );


                payments.add(payment);
            }


            // =========================
            // CLOSE RESOURCES
            // =========================

            rs.close();

            ps.close();

            con.close();


            // =========================
            // SEND DATA TO JSP
            // =========================

            request.setAttribute(
                "payments",
                payments
            );


            request.getRequestDispatcher(
                "AdminPayments.jsp"
            ).forward(
                request,
                response
            );


        } catch (Exception e) {

            e.printStackTrace();


            response.setContentType(
                "text/html;charset=UTF-8"
            );


            response.getWriter().println(
                "<h2>Admin Payment Error</h2>"
            );


            response.getWriter().println(
                "<p><b>Error:</b> "
                + e.getMessage()
                + "</p>"
            );
        }
    }
}