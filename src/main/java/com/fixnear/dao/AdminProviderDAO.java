package com.fixnear.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.fixnear.model.AdminProvider;
import com.fixnear.util.DBConnection;

public class AdminProviderDAO {

	public List<AdminProvider> getPendingProviders() throws SQLException {

		List<AdminProvider> providers = new ArrayList<>();

		String sql = "SELECT " + "sp.provider_id, " + "sp.user_id, " + "u.full_name, " + "u.email, " + "u.mobile, "
				+ "sp.business_name, " + "sp.description, " + "sp.experience_years, " + "sp.verification_status "
				+ "FROM service_providers sp " + "JOIN users u ON sp.user_id = u.user_id "
				+ "WHERE sp.verification_status = 'PENDING' " + "ORDER BY sp.provider_id DESC";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {

				AdminProvider provider = new AdminProvider();

				provider.setProviderId(rs.getLong("provider_id"));
				provider.setUserId(rs.getLong("user_id"));
				provider.setFullName(rs.getString("full_name"));
				provider.setEmail(rs.getString("email"));
				provider.setMobile(rs.getString("mobile"));
				provider.setBusinessName(rs.getString("business_name"));
				provider.setDescription(rs.getString("description"));
				provider.setExperienceYears(rs.getInt("experience_years"));
				provider.setVerificationStatus(rs.getString("verification_status"));

				providers.add(provider);
			}
		}

		return providers;
	}

	public boolean updateVerificationStatus(Long providerId, String status) throws SQLException {

		if (providerId == null || providerId <= 0) {
			throw new IllegalArgumentException("Invalid provider ID.");
		}

		if (!"VERIFIED".equals(status) && !"REJECTED".equals(status)) {
			throw new IllegalArgumentException("Invalid verification status.");
		}

		String sql = "UPDATE service_providers " + "SET verification_status = ? " + "WHERE provider_id = ? "
				+ "AND verification_status = 'PENDING'";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, status);
			ps.setLong(2, providerId);

			return ps.executeUpdate() == 1;
		}
	}
}