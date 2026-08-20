package com.carrental.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.carrental.dao.DBConnection;

@WebServlet("/BookingHistoryServlet")
public class BookingHistoryServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // =========================
        // CHECK LOGIN
        // =========================

        HttpSession session =
                request.getSession(false);

        if (session == null ||
            session.getAttribute("customer_id") == null) {

            response.sendRedirect("Login.jsp");

            return;
        }


        // =========================
        // GET LOGGED-IN CUSTOMER
        // =========================

        int customerId =
                (Integer) session.getAttribute("customer_id");


        List<Map<String, Object>> bookings =
                new ArrayList<>();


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
            // GET BOOKING + PAYMENT
            // =========================

            String sql =
                    "SELECT b.booking_id, "
                    + "c.name, "
                    + "car.car_name, "
                    + "car.model, "
                    + "b.pickup_date, "
                    + "b.return_date, "
                    + "b.total_amount, "
                    + "b.status, "
                    + "p.payment_method, "
                    + "p.payment_status, "
                    + "p.payment_date "
                    + "FROM Booking b "
                    + "INNER JOIN Customer c "
                    + "ON b.customer_id = c.customer_id "
                    + "INNER JOIN Car car "
                    + "ON b.car_id = car.car_id "
                    + "LEFT JOIN Payment p "
                    + "ON b.booking_id = p.booking_id "
                    + "WHERE b.customer_id = ? "
                    + "ORDER BY b.booking_id ASC";


            PreparedStatement ps =
                    con.prepareStatement(sql);


            ps.setInt(
                1,
                customerId
            );


            ResultSet rs =
                    ps.executeQuery();


            // =========================
            // READ BOOKINGS
            // =========================

            while (rs.next()) {

                Map<String, Object> booking =
                        new HashMap<>();


                booking.put(
                    "booking_id",
                    rs.getInt("booking_id")
                );


                booking.put(
                    "name",
                    rs.getString("name")
                );


                booking.put(
                    "car_name",
                    rs.getString("car_name")
                );


                booking.put(
                    "model",
                    rs.getString("model")
                );


                booking.put(
                    "pickup_date",
                    rs.getString("pickup_date")
                );


                booking.put(
                    "return_date",
                    rs.getString("return_date")
                );


                booking.put(
                    "total_amount",
                    rs.getDouble("total_amount")
                );


                booking.put(
                    "status",
                    rs.getString("status")
                );


                // =========================
                // PAYMENT METHOD
                // =========================

                booking.put(
                    "payment_method",
                    rs.getString("payment_method")
                );


                // =========================
                // PAYMENT STATUS
                // =========================

                booking.put(
                    "payment_status",
                    rs.getString("payment_status")
                );


                // =========================
                // PAYMENT DATE
                // =========================

                booking.put(
                    "payment_date",
                    rs.getString("payment_date")
                );


                bookings.add(booking);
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
                "bookings",
                bookings
            );


            RequestDispatcher rd =
                    request.getRequestDispatcher(
                        "BookingHistory.jsp"
                    );


            rd.forward(
                request,
                response
            );


        } catch (Exception e) {

            e.printStackTrace();


            response.setContentType(
                "text/html;charset=UTF-8"
            );


            response.getWriter().println(
                "<h2>Error loading booking history</h2>"
            );


            response.getWriter().println(
                "<p><b>Error:</b> "
                + e.getMessage()
                + "</p>"
            );
        }
    }
}