package com.carrental.dao;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

public class CarTest {

    public static void main(String[] args) {

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM Car";

            Statement stmt = con.createStatement();

            ResultSet rs = stmt.executeQuery(sql);

            while (rs.next()) {

                System.out.println(
                    rs.getInt("car_id") + "  " +
                    rs.getString("car_name") + "  " +
                    rs.getString("model") + "  " +
                    rs.getString("car_type") + "  " +
                    rs.getDouble("rent_per_day") + "  " +
                    rs.getString("status")
                );
            }

            con.close();

        } catch (Exception e) {

            e.printStackTrace();

        }
    }
}