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

@WebServlet("/AddCarServlet")
public class AddCarServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        // =========================
        // CHECK ADMIN LOGIN
        // =========================

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("admin_id") == null) {

            response.sendRedirect("AdminLogin.jsp");
            return;
        }

        // =========================
        // GET FORM DATA
        // =========================

        String carName =
                request.getParameter("car_name");

        String model =
                request.getParameter("model");

        String carType =
                request.getParameter("car_type");

        String rentPerDay =
                request.getParameter("rent_per_day");

        String status =
                request.getParameter("status");

        try {

            // =========================
            // VALIDATE DATA
            // =========================

            if (carName == null || carName.trim().isEmpty()
                    || model == null || model.trim().isEmpty()
                    || carType == null || carType.trim().isEmpty()
                    || rentPerDay == null || rentPerDay.trim().isEmpty()
                    || status == null || status.trim().isEmpty()) {

                response.getWriter().println(
                    "<h2>All fields are required!</h2>"
                );

                return;
            }

            double rent =
                    Double.parseDouble(rentPerDay);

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
            // INSERT CAR
            // =========================

            String sql =
                    "INSERT INTO Car "
                    + "(car_name, model, car_type, rent_per_day, status) "
                    + "VALUES (?, ?, ?, ?, ?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, carName);
            ps.setString(2, model);
            ps.setString(3, carType);
            ps.setDouble(4, rent);
            ps.setString(5, status);

            int rows =
                    ps.executeUpdate();

            ps.close();
            con.close();

            // =========================
            // CHECK INSERT RESULT
            // =========================

            if (rows > 0) {

                // Go back to Manage Cars
                response.sendRedirect(
                    "AdminCarsServlet"
                );

            } else {

                response.getWriter().println(
                    "<h2>Car could not be added!</h2>"
                );
            }

        } catch (NumberFormatException e) {

            response.getWriter().println(
                "<h2>Invalid rent amount!</h2>"
            );

            response.getWriter().println(
                "<p>Please enter a valid number.</p>"
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println(
                "<h2>Add Car Error</h2>"
            );

            response.getWriter().println(
                "<p><b>Error:</b> "
                + e.getMessage()
                + "</p>"
            );
        }
    }
}