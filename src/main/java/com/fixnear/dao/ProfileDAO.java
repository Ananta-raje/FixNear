package com.fixnear.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.fixnear.model.CustomerProfile;
import com.fixnear.util.DBConnection;

public class ProfileDAO {

	// Retrieve customer profile
	public CustomerProfile getProfileByUserId(Long userId) throws SQLException {

		String sql = "SELECT u.user_id, u.full_name, u.email, u.mobile, " + "c.address, c.city, c.state, c.pincode "
				+ "FROM users u " + "INNER JOIN customers c ON u.user_id = c.user_id "
				+ "WHERE u.user_id = ? AND u.role = 'CUSTOMER'";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setLong(1, userId);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					CustomerProfile profile = new CustomerProfile();

					profile.setUserId(rs.getLong("user_id"));
					profile.setFullName(rs.getString("full_name"));
					profile.setEmail(rs.getString("email"));
					profile.setMobile(rs.getString("mobile"));
					profile.setAddress(rs.getString("address"));
					profile.setCity(rs.getString("city"));
					profile.setState(rs.getString("state"));
					profile.setPincode(rs.getString("pincode"));

					return profile;
				}
			}
		}

		return null;
	}

	// Update customer profile
	public boolean updateProfile(CustomerProfile profile) throws SQLException {

		String userSql = "UPDATE users SET full_name = ?, mobile = ? " + "WHERE user_id = ? AND role = 'CUSTOMER'";

		String customerSql = "UPDATE customers SET address = ?, city = ?, "
				+ "state = ?, pincode = ? WHERE user_id = ?";

		try (Connection con = DBConnection.getConnection()) {

			con.setAutoCommit(false);

			try {

				// Update users table
				int userRows;

				try (PreparedStatement ps = con.prepareStatement(userSql)) {

					ps.setString(1, profile.getFullName());
					ps.setString(2, profile.getMobile());
					ps.setLong(3, profile.getUserId());

					userRows = ps.executeUpdate();
				}

				if (userRows != 1) {
					throw new SQLException("Customer account not found.");
				}

				// Update customers table
				int customerRows;

				try (PreparedStatement ps = con.prepareStatement(customerSql)) {

					ps.setString(1, profile.getAddress());
					ps.setString(2, profile.getCity());
					ps.setString(3, profile.getState());
					ps.setString(4, profile.getPincode());
					ps.setLong(5, profile.getUserId());

					customerRows = ps.executeUpdate();
				}

				if (customerRows != 1) {
					throw new SQLException("Customer profile not found.");
				}

				// Commit transaction
				con.commit();

				return true;

			} catch (SQLException | RuntimeException e) {

				con.rollback();
				throw e;
			}
		}
	}
}