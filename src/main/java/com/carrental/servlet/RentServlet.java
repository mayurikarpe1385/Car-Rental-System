package com.carrental.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RentServlet")
public class RentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        PrintWriter out = response.getWriter();

        String carId = request.getParameter("car_id");

        out.println("<html>");
        out.println("<head>");
        out.println("<title>Rent Car</title>");
        out.println("</head>");

        out.println("<body>");

        out.println("<h1>Rent a Car</h1>");

        out.println("<form action='BookingServlet' method='post'>");

        out.println("<input type='hidden' name='car_id' value='" + carId + "'>");

        out.println("<label>Customer Name:</label><br>");
        out.println("<input type='text' name='customer_name' required><br><br>");

        out.println("<label>Phone Number:</label><br>");
        out.println("<input type='text' name='phone' required><br><br>");

        out.println("<label>Pickup Date:</label><br>");
        out.println("<input type='date' name='pickup_date' required><br><br>");

        out.println("<label>Return Date:</label><br>");
        out.println("<input type='date' name='return_date' required><br><br>");

        out.println("<input type='submit' value='Confirm Rental'>");

        out.println("</form>");

        out.println("</body>");
        out.println("</html>");
    }
}