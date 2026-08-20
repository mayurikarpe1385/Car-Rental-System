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
import jakarta.servlet.http.HttpSession;

import com.carrental.dao.DBConnection;

@WebServlet("/AdminBookingsServlet")
public class AdminBookingsServlet extends HttpServlet {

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


        // =========================
        // BOOKING LIST
        // =========================

        List<Map<String, Object>> bookings =
                new ArrayList<>();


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
            // GET BOOKING + CUSTOMER
            // + CAR + PAYMENT DETAILS
            // =========================

            String sql =
                    "SELECT "
                    + "b.booking_id, "
                    + "b.customer_id, "
                    + "c.name AS customer_name, "
                    + "b.car_id, "
                    + "car.car_name, "
                    + "car.model, "
                    + "car.car_type, "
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
                    + "ORDER BY b.booking_id ASC";


            PreparedStatement stmt =
                    con.prepareStatement(sql);


            ResultSet rs =
                    stmt.executeQuery();


            // =========================
            // READ BOOKING DATA
            // =========================

            while (rs.next()) {

                Map<String, Object> booking =
                        new HashMap<>();


                // =========================
                // BOOKING ID
                // =========================

                booking.put(
                        "booking_id",
                        rs.getInt("booking_id")
                );


                // =========================
                // CUSTOMER ID
                // =========================

                booking.put(
                        "customer_id",
                        rs.getInt("customer_id")
                );


                // =========================
                // CUSTOMER NAME
                // =========================

                booking.put(
                        "customer_name",
                        rs.getString("customer_name")
                );


                // =========================
                // CAR ID
                // =========================

                booking.put(
                        "car_id",
                        rs.getInt("car_id")
                );


                // =========================
                // CAR NAME
                // =========================

                booking.put(
                        "car_name",
                        rs.getString("car_name")
                );


                // =========================
                // MODEL
                // =========================

                booking.put(
                        "model",
                        rs.getString("model")
                );


                // =========================
                // CAR TYPE
                // =========================

                booking.put(
                        "car_type",
                        rs.getString("car_type")
                );


                // =========================
                // PICKUP DATE
                // =========================

                booking.put(
                        "pickup_date",
                        rs.getDate("pickup_date")
                );


                // =========================
                // RETURN DATE
                // =========================

                booking.put(
                        "return_date",
                        rs.getDate("return_date")
                );


                // =========================
                // TOTAL AMOUNT
                // =========================

                booking.put(
                        "total_amount",
                        rs.getDouble("total_amount")
                );


                // =========================
                // BOOKING STATUS
                // =========================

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
                        rs.getDate("payment_date")
                );


                bookings.add(booking);
            }


            // =========================
            // CLOSE RESOURCES
            // =========================

            rs.close();

            stmt.close();

            con.close();


            // =========================
            // SEND DATA TO JSP
            // =========================

            request.setAttribute(
                    "bookings",
                    bookings
            );


            // =========================
            // OPEN ADMIN BOOKINGS JSP
            // =========================

            request.getRequestDispatcher(
                    "AdminBookings.jsp"
            ).forward(request, response);


        } catch (Exception e) {

            e.printStackTrace();


            response.setContentType(
                    "text/html;charset=UTF-8"
            );


            response.getWriter().println(
                    "<h2>Admin Booking Error</h2>"
            );


            response.getWriter().println(
                    "<p><b>Error:</b> "
                    + e.getMessage()
                    + "</p>"
            );
        }
    }
}