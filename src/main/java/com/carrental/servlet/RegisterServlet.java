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

import com.carrental.dao.DBConnection;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        // =========================
        // GET FORM DATA
        // =========================

        String name =
                request.getParameter("name");

        String email =
                request.getParameter("email");

        String phone =
                request.getParameter("phone");

        String password =
                request.getParameter("password");


        Connection con = null;
        PreparedStatement checkPs = null;
        PreparedStatement insertPs = null;
        ResultSet rs = null;


        try {

            // =========================
            // VALIDATE DATA
            // =========================

            if (name == null || name.trim().isEmpty()
                    || email == null || email.trim().isEmpty()
                    || phone == null || phone.trim().isEmpty()
                    || password == null || password.trim().isEmpty()) {

                response.getWriter().println(
                    "<h2>All fields are required!</h2>"
                );

                response.getWriter().println(
                    "<a href='Register.jsp'>Back to Registration</a>"
                );

                return;
            }


            // =========================
            // DATABASE CONNECTION
            // =========================

            con =
                DBConnection.getConnection();


            if (con == null) {

                response.getWriter().println(
                    "<h2>Database connection failed!</h2>"
                );

                return;
            }


            // =========================
            // CHECK EMAIL
            // ALREADY EXISTS
            // =========================

            String checkSQL =
                    "SELECT customer_id "
                    + "FROM Customer "
                    + "WHERE email=?";


            checkPs =
                con.prepareStatement(checkSQL);


            checkPs.setString(
                1,
                email.trim()
            );


            rs =
                checkPs.executeQuery();


            if (rs.next()) {

                response.getWriter().println(
                    "<!DOCTYPE html>"
                    + "<html>"
                    + "<head>"
                    + "<title>Registration Failed</title>"
                    + "</head>"
                    + "<body>"
                    + "<h2>Email Already Registered!</h2>"
                    + "<p>An account with this email already exists.</p>"
                    + "<a href='Register.jsp'>Back to Registration</a>"
                    + "</body>"
                    + "</html>"
                );

                return;
            }


            // =========================
            // INSERT NEW CUSTOMER
            // =========================

            String insertSQL =
                    "INSERT INTO Customer "
                    + "(name, email, phone, password) "
                    + "VALUES (?, ?, ?, ?)";


            insertPs =
                con.prepareStatement(insertSQL);


            insertPs.setString(
                1,
                name.trim()
            );

            insertPs.setString(
                2,
                email.trim()
            );

            insertPs.setString(
                3,
                phone.trim()
            );

            insertPs.setString(
                4,
                password
            );


            int rows =
                insertPs.executeUpdate();


            // =========================
            // REGISTRATION SUCCESS
            // =========================

            if (rows > 0) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/Login.jsp"
                );

            } else {

                response.getWriter().println(
                    "<h2>Registration Failed!</h2>"
                );

                response.getWriter().println(
                    "<p>Unable to create your account.</p>"
                );

                response.getWriter().println(
                    "<a href='Register.jsp'>Try Again</a>"
                );
            }


        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType(
                "text/html;charset=UTF-8"
            );

            response.getWriter().println(
                "<h2>Registration Error</h2>"
            );

            response.getWriter().println(
                "<p><b>Error:</b> "
                + e.getMessage()
                + "</p>"
            );

            response.getWriter().println(
                "<a href='Register.jsp'>Back to Registration</a>"
            );

        } finally {

            // =========================
            // CLOSE RESOURCES
            // =========================

            try {
                if (rs != null) {
                    rs.close();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }


            try {
                if (checkPs != null) {
                    checkPs.close();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }


            try {
                if (insertPs != null) {
                    insertPs.close();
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