package com.fixnear.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.fixnear.model.ProviderServiceEntry;
import com.fixnear.util.DBConnection;

public class ProviderServiceManagementDAO {

	public boolean addService(ProviderServiceEntry service) throws SQLException {

		String sql = """
				INSERT INTO provider_services
				(provider_id, category_id, service_description,
				 service_charge, charge_type)
				VALUES (?, ?, ?, ?, ?)
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setLong(1, service.getProviderId());
			ps.setLong(2, service.getCategoryId());
			ps.setString(3, service.getServiceDescription());
			ps.setDouble(4, service.getServiceCharge());
			ps.setString(5, service.getChargeType());

			return ps.executeUpdate() == 1;
		}
	}

	public List<ProviderServiceEntry> getServicesByProviderId(Long providerId) throws SQLException {

		List<ProviderServiceEntry> services = new ArrayList<>();

		String sql = """
				SELECT ps.*, sc.category_name
				FROM provider_services ps
				JOIN service_categories sc
				ON ps.category_id = sc.category_id
				WHERE ps.provider_id = ?
				ORDER BY ps.created_at DESC
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setLong(1, providerId);

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					ProviderServiceEntry service = new ProviderServiceEntry();

					service.setServiceId(rs.getLong("service_id"));
					service.setProviderId(rs.getLong("provider_id"));
					service.setCategoryId(rs.getLong("category_id"));
					service.setCategoryName(rs.getString("category_name"));
					service.setServiceDescription(rs.getString("service_description"));
					service.setServiceCharge(rs.getDouble("service_charge"));
					service.setChargeType(rs.getString("charge_type"));
					service.setActive(rs.getBoolean("is_active"));

					services.add(service);
				}
			}
		}

		return services;
	}

	public Long getProviderIdByUserId(Long userId) throws SQLException {

		String sql = """
				SELECT provider_id
				FROM service_providers
				WHERE user_id = ?
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setLong(1, userId);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {
					return rs.getLong("provider_id");
				}
			}
		}

		return null;
	}

	public boolean updateService(ProviderServiceEntry service) throws SQLException {

		String sql = """
				UPDATE provider_services
				SET category_id = ?,
				    service_description = ?,
				    service_charge = ?,
				    charge_type = ?
				WHERE service_id = ?
				  AND provider_id = ?
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setLong(1, service.getCategoryId());
			ps.setString(2, service.getServiceDescription());
			ps.setDouble(3, service.getServiceCharge());
			ps.setString(4, service.getChargeType());
			ps.setLong(5, service.getServiceId());
			ps.setLong(6, service.getProviderId());

			return ps.executeUpdate() == 1;
		}
	}

	public ProviderServiceEntry getServiceById(Long serviceId, Long providerId) throws SQLException {

		String sql = """
				SELECT ps.*, sc.category_name
				FROM provider_services ps
				JOIN service_categories sc
				ON ps.category_id = sc.category_id
				WHERE ps.service_id = ?
				  AND ps.provider_id = ?
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setLong(1, serviceId);
			ps.setLong(2, providerId);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					ProviderServiceEntry service = new ProviderServiceEntry();

					service.setServiceId(rs.getLong("service_id"));
					service.setProviderId(rs.getLong("provider_id"));
					service.setCategoryId(rs.getLong("category_id"));
					service.setCategoryName(rs.getString("category_name"));
					service.setServiceDescription(rs.getString("service_description"));
					service.setServiceCharge(rs.getDouble("service_charge"));
					service.setChargeType(rs.getString("charge_type"));
					service.setActive(rs.getBoolean("is_active"));

					return service;
				}
			}
		}

		return null;
	}

	public boolean deactivateService(Long serviceId, Long providerId) throws SQLException {

		String sql = """
				UPDATE provider_services
				SET is_active = FALSE
				WHERE service_id = ?
				  AND provider_id = ?
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setLong(1, serviceId);
			ps.setLong(2, providerId);

			return ps.executeUpdate() == 1;
		}
	}

	public boolean activateService(Long serviceId, Long providerId) throws SQLException {

		String sql = """
				UPDATE provider_services
				SET is_active = TRUE
				WHERE service_id = ?
				  AND provider_id = ?
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setLong(1, serviceId);
			ps.setLong(2, providerId);

			return ps.executeUpdate() == 1;
		}
	}
}