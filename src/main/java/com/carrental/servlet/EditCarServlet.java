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

@WebServlet("/EditCarServlet")
public class EditCarServlet extends HttpServlet {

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
        // GET CAR ID
        // =========================

        String carId =
                request.getParameter("car_id");

        if (carId == null ||
            carId.trim().isEmpty()) {

            response.getWriter().println(
                "<h2>Car ID is missing!</h2>"
            );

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
            // GET CAR FROM DATABASE
            // =========================

            String sql =
                    "SELECT car_id, car_name, model, "
                    + "car_type, rent_per_day, status "
                    + "FROM Car "
                    + "WHERE car_id=?";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setInt(
                1,
                Integer.parseInt(carId)
            );

            ResultSet rs =
                    ps.executeQuery();

            if (rs.next()) {

                // Send car details to EditCar.jsp

                request.setAttribute(
                    "car_id",
                    rs.getInt("car_id")
                );

                request.setAttribute(
                    "car_name",
                    rs.getString("car_name")
                );

                request.setAttribute(
                    "model",
                    rs.getString("model")
                );

                request.setAttribute(
                    "car_type",
                    rs.getString("car_type")
                );

                request.setAttribute(
                    "rent_per_day",
                    rs.getDouble("rent_per_day")
                );

                request.setAttribute(
                    "status",
                    rs.getString("status")
                );

                rs.close();
                ps.close();
                con.close();

                // Open EditCar.jsp

                request.getRequestDispatcher(
                    "EditCar.jsp"
                ).forward(request, response);

            } else {

                rs.close();
                ps.close();
                con.close();

                response.getWriter().println(
                    "<h2>Car not found!</h2>"
                );
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println(
                "<h2>Edit Car Error</h2>"
            );

            response.getWriter().println(
                "<p><b>Error:</b> "
                + e.getMessage()
                + "</p>"
            );
        }
    }
}