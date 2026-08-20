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

@WebServlet("/AdminCarsServlet")
public class AdminCarsServlet extends HttpServlet {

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

        List<Map<String, Object>> cars =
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
            // GET ALL CARS
            // =========================

            String sql =
                    "SELECT car_id, car_name, model, "
                    + "car_type, rent_per_day, status "
                    + "FROM Car "
                    + "ORDER BY car_id ASC";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ResultSet rs =
                    ps.executeQuery();

            while (rs.next()) {

                Map<String, Object> car =
                        new HashMap<>();

                car.put(
                    "car_id",
                    rs.getInt("car_id")
                );

                car.put(
                    "car_name",
                    rs.getString("car_name")
                );

                car.put(
                    "model",
                    rs.getString("model")
                );

                car.put(
                    "car_type",
                    rs.getString("car_type")
                );

                car.put(
                    "rent_per_day",
                    rs.getDouble("rent_per_day")
                );

                car.put(
                    "status",
                    rs.getString("status")
                );

                cars.add(car);
            }

            rs.close();
            ps.close();
            con.close();

            // =========================
            // SEND DATA TO JSP
            // =========================

            request.setAttribute(
                "cars",
                cars
            );

            RequestDispatcher rd =
                    request.getRequestDispatcher(
                        "AdminCars.jsp"
                    );

            rd.forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType(
                "text/html"
            );

            response.getWriter().println(
                "<h2>Error loading cars</h2>"
            );

            response.getWriter().println(
                "<p>" + e.getMessage() + "</p>"
            );
        }
    }
}