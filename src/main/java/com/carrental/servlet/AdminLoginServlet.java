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

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        String username =
                request.getParameter("username");

        String password =
                request.getParameter("password");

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
            // CHECK ADMIN
            // =========================

            String sql =
                    "SELECT admin_id, username "
                    + "FROM Admin "
                    + "WHERE username=? AND password=?";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs =
                    ps.executeQuery();


            // =========================
            // LOGIN SUCCESS
            // =========================

            if (rs.next()) {

                int adminId =
                        rs.getInt("admin_id");

                String adminUsername =
                        rs.getString("username");


                // =========================
                // CREATE ADMIN SESSION
                // =========================

                HttpSession session =
                        request.getSession();

                session.setAttribute(
                        "admin_id",
                        adminId
                );

                session.setAttribute(
                        "admin_username",
                        adminUsername
                );


                // =========================
                // OPEN ADMIN DASHBOARD
                // =========================

                response.sendRedirect(
                        "AdminDashboard.jsp"
                );

            } else {

                // =========================
                // INVALID LOGIN
                // =========================

                response.getWriter().println(
                    "<h2>Invalid Admin Username or Password</h2>"
                );

                response.getWriter().println(
                    "<p>Please try again.</p>"
                );

                response.getWriter().println(
                    "<a href='AdminLogin.jsp'>"
                    + "Back to Admin Login"
                    + "</a>"
                );
            }


            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

            response.getWriter().println(
                "<h2>Admin Login Error</h2>"
            );

            response.getWriter().println(
                "<p>"
                + e.getMessage()
                + "</p>"
            );
        }
    }
}