package com.fixnear.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import com.fixnear.model.User;
import com.fixnear.util.DBConnection;

public class UserDAO {

    public Long saveUser(User user) throws SQLException {

        String userSql = "INSERT INTO users "
                + "(full_name, email, mobile, password_hash, role) "
                + "VALUES (?, ?, ?, ?, ?)";

        String customerSql =
                "INSERT INTO customers (user_id) VALUES (?)";

        String providerSql =
                "INSERT INTO service_providers (user_id) VALUES (?)";

        try (Connection con = DBConnection.getConnection()) {

            con.setAutoCommit(false);

            try {
                Long userId;

                // Step 1: Insert into users table
                try (PreparedStatement ps = con.prepareStatement(
                        userSql, Statement.RETURN_GENERATED_KEYS)) {

                    ps.setString(1, user.getFullName());
                    ps.setString(2, user.getEmail());
                    ps.setString(3, user.getMobile());
                    ps.setString(4, user.getPasswordHash());
                    ps.setString(5, user.getRole());

                    int rows = ps.executeUpdate();

                    if (rows != 1) {
                        throw new SQLException("User insertion failed");
                    }

                    try (ResultSet rs = ps.getGeneratedKeys()) {

                        if (!rs.next()) {
                            throw new SQLException("User ID not generated");
                        }

                        userId = rs.getLong(1);
                    }
                }

                // Step 2: Insert corresponding profile
                String profileSql = "CUSTOMER".equals(user.getRole())
                        ? customerSql : providerSql;

                try (PreparedStatement ps = con.prepareStatement(profileSql)) {

                    ps.setLong(1, userId);
                    ps.executeUpdate();
                }

                // Step 3: Commit transaction
                con.commit();

                return userId;

            } catch (SQLException | RuntimeException e) {

                con.rollback();
                throw e;
            }
        }
    }
}