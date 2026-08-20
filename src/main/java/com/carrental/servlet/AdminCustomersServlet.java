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

@WebServlet("/AdminCustomersServlet")
public class AdminCustomersServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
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

        List<Map<String, Object>> customers =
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
            // GET ALL CUSTOMERS
            // =========================

            String sql =
                    "SELECT customer_id, name, email, phone "
                    + "FROM Customer "
                    + "ORDER BY customer_id DESC";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ResultSet rs =
                    ps.executeQuery();

            while (rs.next()) {

                Map<String, Object> customer =
                        new HashMap<>();

                customer.put(
                    "customer_id",
                    rs.getInt("customer_id")
                );

                customer.put(
                    "name",
                    rs.getString("name")
                );

                customer.put(
                    "email",
                    rs.getString("email")
                );

                customer.put(
                    "phone",
                    rs.getString("phone")
                );

                customers.add(customer);
            }

            rs.close();
            ps.close();
            con.close();

            // =========================
            // SEND DATA TO JSP
            // =========================

            request.setAttribute(
                "customers",
                customers
            );

            RequestDispatcher rd =
                    request.getRequestDispatcher(
                        "AdminCustomers.jsp"
                    );

            rd.forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println(
                "<h2>Error loading customers</h2>"
            );

            response.getWriter().println(
                "<p>" + e.getMessage() + "</p>"
            );
        }
    }
}