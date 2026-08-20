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

@WebServlet("/UpdateCarServlet")
public class UpdateCarServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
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
        // GET FORM VALUES
        // =========================

        String carId =
                request.getParameter("car_id");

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


        // =========================
        // VALIDATE VALUES
        // =========================

        if (carId == null || carId.trim().isEmpty() ||
            carName == null || carName.trim().isEmpty() ||
            model == null || model.trim().isEmpty() ||
            carType == null || carType.trim().isEmpty() ||
            rentPerDay == null || rentPerDay.trim().isEmpty() ||
            status == null || status.trim().isEmpty()) {

            response.setContentType("text/html");

            response.getWriter().println(
                "<h2>All fields are required!</h2>"
            );

            return;
        }


        try {

            // =========================
            // CONVERT VALUES
            // =========================

            int id =
                Integer.parseInt(carId);

            double rent =
                Double.parseDouble(rentPerDay);


            // =========================
            // DATABASE CONNECTION
            // =========================

            Connection con =
                    DBConnection.getConnection();

            if (con == null) {

                response.setContentType("text/html");

                response.getWriter().println(
                    "<h2>Database connection failed!</h2>"
                );

                return;
            }


            // =========================
            // UPDATE CAR
            // =========================

            String sql =
                    "UPDATE Car SET "
                    + "car_name=?, "
                    + "model=?, "
                    + "car_type=?, "
                    + "rent_per_day=?, "
                    + "status=? "
                    + "WHERE car_id=?";


            PreparedStatement ps =
                    con.prepareStatement(sql);


            ps.setString(1, carName);
            ps.setString(2, model);
            ps.setString(3, carType);
            ps.setDouble(4, rent);
            ps.setString(5, status);
            ps.setInt(6, id);


            int rows =
                    ps.executeUpdate();


            ps.close();
            con.close();


            // =========================
            // CHECK RESULT
            // =========================

            if (rows > 0) {

                // Update successful
                response.sendRedirect(
                    "AdminCarsServlet"
                );

            } else {

                response.setContentType("text/html");

                response.getWriter().println(
                    "<h2>Car not found!</h2>"
                );
            }


        } catch (NumberFormatException e) {

            response.setContentType("text/html");

            response.getWriter().println(
                "<h2>Invalid number!</h2>"
            );

            response.getWriter().println(
                "<p>Please enter a valid rent amount.</p>"
            );


        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println(
                "<h2>Update Car Error</h2>"
            );

            response.getWriter().println(
                "<p><b>Error:</b> "
                + e.getMessage()
                + "</p>"
            );
        }
    }
}