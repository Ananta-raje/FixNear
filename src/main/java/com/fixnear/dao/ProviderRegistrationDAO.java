package com.fixnear.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import com.fixnear.model.User;
import com.fixnear.model.ProviderProfile;
import com.fixnear.util.DBConnection;

public class ProviderRegistrationDAO {

	public Long registerProvider(User user, ProviderProfile profile) throws SQLException {

		String userSql = "INSERT INTO users " + "(full_name, email, mobile, password_hash, role) "
				+ "VALUES (?, ?, ?, ?, ?)";

		String providerSql = "INSERT INTO service_providers "
				+ "(user_id, business_name, description, experience_years) " + "VALUES (?, ?, ?, ?)";

		try (Connection con = DBConnection.getConnection()) {

			con.setAutoCommit(false);

			try {

				Long userId;

				// Step 1: Insert user details
				try (PreparedStatement ps = con.prepareStatement(userSql, Statement.RETURN_GENERATED_KEYS)) {

					ps.setString(1, user.getFullName());
					ps.setString(2, user.getEmail());
					ps.setString(3, user.getMobile());
					ps.setString(4, user.getPasswordHash());
					ps.setString(5, "PROVIDER");

					ps.executeUpdate();

					try (ResultSet rs = ps.getGeneratedKeys()) {

						if (!rs.next()) {
							throw new SQLException("User ID not generated.");
						}

						userId = rs.getLong(1);
					}
				}

				// Step 2: Insert provider profile
				try (PreparedStatement ps = con.prepareStatement(providerSql)) {

					ps.setLong(1, userId);
					ps.setString(2, profile.getBusinessName());
					ps.setString(3, profile.getDescription());
					ps.setInt(4, profile.getExperienceYears());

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