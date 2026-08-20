package com.carrental.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.carrental.dao.DBConnection;

@WebServlet("/DeleteCarServlet")
public class DeleteCarServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String carId = request.getParameter("car_id");

        if (carId == null || carId.trim().isEmpty()) {

            response.getWriter().println(
                "<h2>Car ID is missing!</h2>"
            );

            return;
        }

        try {

            Connection con = DBConnection.getConnection();

            if (con == null) {

                response.getWriter().println(
                    "<h2>Database connection failed!</h2>"
                );

                return;
            }

            String sql =
                "DELETE FROM Car WHERE car_id=?";

            PreparedStatement stmt =
                con.prepareStatement(sql);

            stmt.setInt(
                1,
                Integer.parseInt(carId)
            );

            int rows =
                stmt.executeUpdate();

            stmt.close();
            con.close();

            if (rows > 0) {

                response.sendRedirect(
                    "AdminCarsServlet"
                );

            } else {

                response.getWriter().println(
                    "<h2>Car not found!</h2>"
                );
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println(
                "<h2>Delete Car Error</h2>"
            );

            response.getWriter().println(
                "<p><b>Error:</b> "
                + e.getMessage()
                + "</p>"
            );
        }
    }
}