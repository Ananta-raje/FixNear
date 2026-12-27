package com.fixnear.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import com.fixnear.model.ProviderAvailability;
import com.fixnear.util.DBConnection;

import java.sql.Time;

import java.util.ArrayList;
import java.util.List;
import java.sql.ResultSet;

public class ProviderAvailabilityDAO {
	public boolean addAvailability(ProviderAvailability availability) throws SQLException {

		String sql = "INSERT INTO provider_availability "
				+ "(provider_id, day_of_week, start_time, end_time, is_available) " + "VALUES (?, ?, ?, ?, ?)";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setLong(1, availability.getProviderId());
			ps.setString(2, availability.getDayOfWeek());
			ps.setTime(3, java.sql.Time.valueOf(availability.getStartTime()));
			ps.setTime(4, java.sql.Time.valueOf(availability.getEndTime()));
			ps.setBoolean(5, availability.isAvailable());

			return ps.executeUpdate() == 1;
		}
	}

	public List<ProviderAvailability> getAvailabilityByProviderId(Long providerId) throws SQLException {

		List<ProviderAvailability> availabilityList = new ArrayList<>();

		String sql = "SELECT * FROM provider_availability " + "WHERE provider_id = ? ORDER BY day_of_week, start_time";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setLong(1, providerId);

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					ProviderAvailability availability = new ProviderAvailability();

					availability.setAvailabilityId(rs.getLong("availability_id"));

					availability.setProviderId(rs.getLong("provider_id"));

					availability.setDayOfWeek(rs.getString("day_of_week"));

					availability.setStartTime(rs.getTime("start_time").toString());

					availability.setEndTime(rs.getTime("end_time").toString());

					availability.setAvailable(rs.getBoolean("is_available"));

					availabilityList.add(availability);
				}
			}
		}

		return availabilityList;
	}

	public boolean updateAvailability(ProviderAvailability availability) throws SQLException {

		String sql = "UPDATE provider_availability SET " + "day_of_week = ?, start_time = ?, end_time = ?, "
				+ "is_available = ? " + "WHERE availability_id = ? AND provider_id = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, availability.getDayOfWeek());
			ps.setTime(2, Time.valueOf(availability.getStartTime()));
			ps.setTime(3, Time.valueOf(availability.getEndTime()));
			ps.setBoolean(4, availability.isAvailable());
			ps.setLong(5, availability.getAvailabilityId());
			ps.setLong(6, availability.getProviderId());

			return ps.executeUpdate() == 1;
		}
	}

	public ProviderAvailability getAvailabilityById(Long availabilityId, Long providerId) throws SQLException {

		String sql = "SELECT * FROM provider_availability " + "WHERE availability_id = ? AND provider_id = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setLong(1, availabilityId);
			ps.setLong(2, providerId);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					ProviderAvailability availability = new ProviderAvailability();

					availability.setAvailabilityId(rs.getLong("availability_id"));

					availability.setProviderId(rs.getLong("provider_id"));

					availability.setDayOfWeek(rs.getString("day_of_week"));

					availability.setStartTime(rs.getTime("start_time").toString());

					availability.setEndTime(rs.getTime("end_time").toString());

					availability.setAvailable(rs.getBoolean("is_available"));

					return availability;
				}
			}
		}

		return null;
	}
}
