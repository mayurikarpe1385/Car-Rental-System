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

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            // =========================
            // 1. DATABASE CONNECTION
            // =========================

            con = DBConnection.getConnection();

            if (con == null) {

                response.getWriter().println(
                    "<h2>Database connection failed!</h2>"
                );

                return;
            }


            // =========================
            // 2. CHECK LOGIN DETAILS
            // =========================

            String sql =
                    "SELECT customer_id, name, email "
                    + "FROM Customer "
                    + "WHERE email=? AND password=?";

            ps = con.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            rs = ps.executeQuery();


            // =========================
            // 3. LOGIN SUCCESS
            // =========================

            if (rs.next()) {

                int customerId =
                        rs.getInt("customer_id");

                String name =
                        rs.getString("name");

                String customerEmail =
                        rs.getString("email");


                // =========================
                // 4. CREATE LOGIN SESSION
                // =========================

                HttpSession oldSession =
                        request.getSession(false);

                if (oldSession != null) {
                    oldSession.invalidate();
                }

                HttpSession session =
                        request.getSession(true);


                session.setAttribute(
                        "customer_id",
                        customerId
                );

                session.setAttribute(
                        "customer_name",
                        name
                );

                session.setAttribute(
                        "email",
                        customerEmail
                );


                // =========================
                // 5. GO TO CARS PAGE
                // =========================

                response.sendRedirect(
                        request.getContextPath()
                        + "/CarServlet"
                );

            }

            // =========================
            // 6. LOGIN FAILED
            // =========================

            else {

                response.getWriter().println(
                    "<!DOCTYPE html>"
                    + "<html>"
                    + "<head>"
                    + "<title>Login Failed</title>"
                    + "</head>"
                    + "<body>"
                    + "<h2>Invalid Email or Password</h2>"
                    + "<p>Please enter the correct email and password.</p>"
                    + "<a href='Login.jsp'>Back to Login</a>"
                    + "</body>"
                    + "</html>"
                );
            }

        }

        // =========================
        // 7. ERROR HANDLING
        // =========================

        catch (Exception e) {

            e.printStackTrace();

            response.getWriter().println(
                "<h2>Login Error</h2>"
            );

            response.getWriter().println(
                "<p>" + e.getMessage() + "</p>"
            );
        }

        // =========================
        // 8. CLOSE RESOURCES
        // =========================

        finally {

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