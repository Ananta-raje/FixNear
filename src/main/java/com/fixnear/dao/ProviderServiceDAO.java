package com.fixnear.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.fixnear.model.ProviderService;
import com.fixnear.util.DBConnection;

public class ProviderServiceDAO {

	public List<ProviderService> getProvidersByCategory(Long categoryId) throws SQLException {

		List<ProviderService> providers = new ArrayList<>();

		String sql = "SELECT " + "ps.service_id, " + "sp.provider_id, " + "sp.business_name, " + "u.full_name, "
				+ "sp.description, " + "sp.experience_years, " + "ps.service_description, " + "ps.service_charge, "
				+ "ps.charge_type, " + "sp.average_rating, " + "sp.total_reviews " + "FROM provider_services ps "
				+ "JOIN service_providers sp " + "ON ps.provider_id = sp.provider_id " + "JOIN users u "
				+ "ON sp.user_id = u.user_id " + "WHERE ps.category_id = ? " + "AND ps.is_active = TRUE "
				+ "AND sp.verification_status = 'VERIFIED' " + "AND u.account_status = 'ACTIVE' "
				+ "AND u.role = 'PROVIDER'";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setLong(1, categoryId);

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					ProviderService provider = new ProviderService();

					provider.setServiceId(rs.getLong("service_id"));
					provider.setProviderId(rs.getLong("provider_id"));
					provider.setBusinessName(rs.getString("business_name"));
					provider.setFullName(rs.getString("full_name"));
					provider.setDescription(rs.getString("description"));
					provider.setExperienceYears(rs.getInt("experience_years"));
					provider.setServiceDescription(rs.getString("service_description"));
					provider.setServiceCharge(rs.getDouble("service_charge"));
					provider.setChargeType(rs.getString("charge_type"));
					provider.setAverageRating(rs.getDouble("average_rating"));
					provider.setTotalReviews(rs.getInt("total_reviews"));

					providers.add(provider);
				}
			}
		}

		return providers;
	}

	public ProviderService getServiceForBooking(Long serviceId) throws SQLException {

		String sql = "SELECT ps.service_id, ps.provider_id, " + "ps.service_description, ps.service_charge, "
				+ "ps.charge_type, sp.business_name, " + "u.full_name AS provider_name " + "FROM provider_services ps "
				+ "JOIN service_providers sp " + "ON ps.provider_id = sp.provider_id "
				+ "JOIN users u ON sp.user_id = u.user_id " + "WHERE ps.service_id = ? " + "AND ps.is_active = TRUE "
				+ "AND sp.verification_status = 'VERIFIED' " + "AND u.account_status = 'ACTIVE' "
				+ "AND u.role = 'PROVIDER'";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setLong(1, serviceId);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					ProviderService service = new ProviderService();

					service.setServiceId(rs.getLong("service_id"));
					service.setProviderId(rs.getLong("provider_id"));
					service.setBusinessName(rs.getString("business_name"));
					service.setFullName(rs.getString("provider_name"));
					service.setServiceDescription(rs.getString("service_description"));
					service.setServiceCharge(rs.getDouble("service_charge"));
					service.setChargeType(rs.getString("charge_type"));

					return service;
				}
			}
		}

		return null;
	}
}