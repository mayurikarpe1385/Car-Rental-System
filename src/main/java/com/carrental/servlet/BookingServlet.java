package com.carrental.servlet;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.carrental.dao.DBConnection;

@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        String carId = request.getParameter("car_id");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String pickupDate = request.getParameter("pickup_date");
        String returnDate = request.getParameter("return_date");

        try {

            Connection con = DBConnection.getConnection();

            if (con == null) {
                response.getWriter().println(
                    "<h2>Database connection failed!</h2>"
                );
                return;
            }

            /* =========================
               1. GET CAR DETAILS
               ========================= */

            String carSQL =
                    "SELECT car_name, model, car_type, rent_per_day, status "
                    + "FROM Car WHERE car_id=?";

            PreparedStatement carStmt =
                    con.prepareStatement(carSQL);

            carStmt.setInt(
                1,
                Integer.parseInt(carId)
            );

            ResultSet carRs =
                    carStmt.executeQuery();

            if (!carRs.next()) {

                response.getWriter().println(
                    "<h2>Car not found!</h2>"
                );

                carRs.close();
                carStmt.close();
                con.close();

                return;
            }

            double rentPerDay =
                    carRs.getDouble("rent_per_day");

            String carName =
                    carRs.getString("car_name");

            String carModel =
                    carRs.getString("model");

            String carType =
                    carRs.getString("car_type");

            carRs.close();
            carStmt.close();


            /* =========================
               2. CALCULATE RENTAL DAYS
               ========================= */

            LocalDate start =
                    LocalDate.parse(pickupDate);

            LocalDate end =
                    LocalDate.parse(returnDate);

            long days =
                    ChronoUnit.DAYS.between(start, end);

            if (days <= 0) {
                days = 1;
            }

            double totalAmount =
                    days * rentPerDay;


            /* =========================
               3. CHECK DATE AVAILABILITY
               ========================= */

            String checkBookingSQL =
                    "SELECT COUNT(*) FROM Booking "
                    + "WHERE car_id=? "
                    + "AND status='Booked' "
                    + "AND pickup_date < ? "
                    + "AND return_date > ?";

            PreparedStatement checkStmt =
                    con.prepareStatement(checkBookingSQL);

            checkStmt.setInt(
                1,
                Integer.parseInt(carId)
            );

            checkStmt.setString(
                2,
                returnDate
            );

            checkStmt.setString(
                3,
                pickupDate
            );

            ResultSet checkRs =
                    checkStmt.executeQuery();

            if (checkRs.next()
                    && checkRs.getInt(1) > 0) {

                response.getWriter().println(
                    "<h2>Sorry! This car is already booked for these dates.</h2>"
                );

                checkRs.close();
                checkStmt.close();
                con.close();

                return;
            }

            checkRs.close();
            checkStmt.close();


            /* =========================
               4. FIND CUSTOMER
               ========================= */

            int customerId = 0;

            String customerSQL =
                    "SELECT customer_id "
                    + "FROM Customer "
                    + "WHERE email=?";

            PreparedStatement customerStmt =
                    con.prepareStatement(customerSQL);

            customerStmt.setString(
                1,
                email
            );

            ResultSet customerRs =
                    customerStmt.executeQuery();

            if (customerRs.next()) {

                customerId =
                        customerRs.getInt("customer_id");

            } else {

                /* =========================
                   5. INSERT NEW CUSTOMER
                   ========================= */

                String insertCustomer =
                        "INSERT INTO Customer "
                        + "(name, email, phone, password) "
                        + "VALUES (?, ?, ?, ?)";

                PreparedStatement insertStmt =
                        con.prepareStatement(
                            insertCustomer,
                            PreparedStatement.RETURN_GENERATED_KEYS
                        );

                insertStmt.setString(1, name);
                insertStmt.setString(2, email);
                insertStmt.setString(3, phone);

                insertStmt.setString(
                    4,
                    "booking"
                );

                insertStmt.executeUpdate();

                ResultSet generatedCustomerKeys =
                        insertStmt.getGeneratedKeys();

                if (generatedCustomerKeys.next()) {

                    customerId =
                        generatedCustomerKeys.getInt(1);
                }

                generatedCustomerKeys.close();
                insertStmt.close();
            }

            customerRs.close();
            customerStmt.close();


            /* =========================
               6. INSERT BOOKING
               ========================= */

            String bookingSQL =
                    "INSERT INTO Booking "
                    + "(customer_id, car_id, pickup_date, "
                    + "return_date, total_amount, status) "
                    + "VALUES (?, ?, ?, ?, ?, ?)";

            PreparedStatement bookingStmt =
                    con.prepareStatement(
                        bookingSQL,
                        PreparedStatement.RETURN_GENERATED_KEYS
                    );

            bookingStmt.setInt(
                1,
                customerId
            );

            bookingStmt.setInt(
                2,
                Integer.parseInt(carId)
            );

            bookingStmt.setString(
                3,
                pickupDate
            );

            bookingStmt.setString(
                4,
                returnDate
            );

            bookingStmt.setDouble(
                5,
                totalAmount
            );

            bookingStmt.setString(
                6,
                "Booked"
            );

            bookingStmt.executeUpdate();


            /* =========================
               7. GET GENERATED BOOKING ID
               ========================= */

            int bookingId = 0;

            ResultSet bookingKeys =
                    bookingStmt.getGeneratedKeys();

            if (bookingKeys.next()) {

                bookingId =
                    bookingKeys.getInt(1);
            }

            bookingKeys.close();
            bookingStmt.close();


            if (bookingId == 0) {

                response.getWriter().println(
                    "<h2>Booking created, but Booking ID could not be obtained.</h2>"
                );

                con.close();
                return;
            }


            /* =========================
               8. SEND DATA TO PAYMENT.JSP
               ========================= */

            String paymentURL =
                    "Payment.jsp"
                    + "?booking_id="
                    + bookingId
                    + "&car_id="
                    + URLEncoder.encode(
                        carId,
                        StandardCharsets.UTF_8
                    )
                    + "&car_name="
                    + URLEncoder.encode(
                        carName,
                        StandardCharsets.UTF_8
                    )
                    + "&car_model="
                    + URLEncoder.encode(
                        carModel,
                        StandardCharsets.UTF_8
                    )
                    + "&car_type="
                    + URLEncoder.encode(
                        carType,
                        StandardCharsets.UTF_8
                    )
                    + "&name="
                    + URLEncoder.encode(
                        name,
                        StandardCharsets.UTF_8
                    )
                    + "&pickup_date="
                    + URLEncoder.encode(
                        pickupDate,
                        StandardCharsets.UTF_8
                    )
                    + "&return_date="
                    + URLEncoder.encode(
                        returnDate,
                        StandardCharsets.UTF_8
                    )
                    + "&total="
                    + URLEncoder.encode(
                        String.valueOf(totalAmount),
                        StandardCharsets.UTF_8
                    );

            con.close();


            /* =========================
               9. OPEN PAYMENT PAGE
               ========================= */

            response.sendRedirect(paymentURL);


        } catch (Exception e) {

            e.printStackTrace();

            response.getWriter().println(
                "<h2>Booking Error</h2>"
            );

            response.getWriter().println(
                "<p><b>Error Type:</b> "
                + e.getClass().getName()
                + "</p>"
            );

            response.getWriter().println(
                "<p><b>Error Message:</b> "
                + e.getMessage()
                + "</p>"
            );
        }
    }
}