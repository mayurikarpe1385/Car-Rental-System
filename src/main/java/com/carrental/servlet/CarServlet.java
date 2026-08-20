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

@WebServlet("/CarServlet")
public class CarServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // ==========================================
        // 1. CHECK WHETHER USER IS LOGGED IN
        // ==========================================

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("customer_id") == null) {

            response.sendRedirect("Login.jsp");
            return;
        }


        // ==========================================
        // 2. CREATE CAR LIST
        // ==========================================

        List<Map<String, Object>> cars =
                new ArrayList<>();

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            // ==========================================
            // 3. DATABASE CONNECTION
            // ==========================================

            con = DBConnection.getConnection();

            if (con == null) {

                response.getWriter().println(
                    "<h2>Database connection failed!</h2>"
                );

                return;
            }


            // ==========================================
            // 4. GET ALL CARS
            // ==========================================

            String sql = "SELECT * FROM Car";

            ps = con.prepareStatement(sql);

            rs = ps.executeQuery();


            // ==========================================
            // 5. STORE CAR DATA
            // ==========================================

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


            // ==========================================
            // 6. SEND CAR DATA TO cars.jsp
            // ==========================================

            request.setAttribute(
                "cars",
                cars
            );

            RequestDispatcher rd =
                    request.getRequestDispatcher(
                        "cars.jsp"
                    );

            rd.forward(request, response);


        } catch (Exception e) {

            e.printStackTrace();

            response.getWriter().println(
                "<h2>Error loading cars</h2>"
            );

            response.getWriter().println(
                "<p>" + e.getMessage() + "</p>"
            );

        } finally {

            // ==========================================
            // 7. CLOSE DATABASE RESOURCES
            // ==========================================

            try {
                if (rs != null) {
                    rs.close();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }

            try {
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }

            try {
                if (con != null) {
                    con.close();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}