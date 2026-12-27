package com.fixnear.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Statement;

import com.fixnear.model.Booking;
import com.fixnear.util.DBConnection;

import java.util.ArrayList;
import java.util.List;
import java.sql.ResultSet;

public class BookingDAO {

	public Long createBooking(Booking booking) throws SQLException {

		String sql = "INSERT INTO bookings " + "(customer_id, provider_id, service_id, booking_date, "
				+ "booking_time, service_address, customer_notes, total_amount) " + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

			ps.setLong(1, booking.getCustomerId());
			ps.setLong(2, booking.getProviderId());
			ps.setLong(3, booking.getServiceId());
			ps.setDate(4, java.sql.Date.valueOf(booking.getBookingDate()));
			ps.setTime(5, java.sql.Time.valueOf(booking.getBookingTime()));
			ps.setString(6, booking.getServiceAddress());
			ps.setString(7, booking.getCustomerNotes());
			ps.setBigDecimal(8, booking.getTotalAmount());

			int rows = ps.executeUpdate();

			if (rows == 1) {
				try (var rs = ps.getGeneratedKeys()) {
					if (rs.next()) {
						return rs.getLong(1);
					}
				}
			}
		}

		return null;
	}

	public List<Booking> getBookingsByProviderId(Long providerId) throws SQLException {

		List<Booking> bookings = new ArrayList<>();

		String sql = "SELECT b.*, " + "u.full_name AS customer_name, " + "u.mobile AS customer_mobile, "
				+ "ps.service_description " + "FROM bookings b " + "JOIN customers c ON b.customer_id = c.user_id "
				+ "JOIN users u ON c.user_id = u.user_id "
				+ "JOIN provider_services ps ON b.service_id = ps.service_id " + "WHERE b.provider_id = ? "
				+ "ORDER BY b.created_at DESC";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setLong(1, providerId);

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					Booking booking = new Booking();

					booking.setBookingId(rs.getLong("booking_id"));
					booking.setCustomerId(rs.getLong("customer_id"));
					booking.setProviderId(rs.getLong("provider_id"));
					booking.setServiceId(rs.getLong("service_id"));

					booking.setBookingDate(rs.getDate("booking_date").toLocalDate());

					booking.setBookingTime(rs.getTime("booking_time").toLocalTime());

					booking.setServiceAddress(rs.getString("service_address"));

					booking.setCustomerNotes(rs.getString("customer_notes"));

					booking.setTotalAmount(rs.getBigDecimal("total_amount"));

					booking.setBookingStatus(rs.getString("booking_status"));

					booking.setCustomerName(rs.getString("customer_name"));

					booking.setCustomerMobile(rs.getString("customer_mobile"));

					booking.setServiceDescription(rs.getString("service_description"));

					bookings.add(booking);
				}
			}
		}

		return bookings;
	}

	public boolean updateBookingStatus(Long bookingId, Long providerId, Long changedBy, String newStatus)
			throws SQLException {

		String selectSQL = "SELECT booking_status FROM bookings "
				+ "WHERE booking_id = ? AND provider_id = ? FOR UPDATE";

		String updateSQL = "UPDATE bookings SET booking_status = ? " + "WHERE booking_id = ? AND provider_id = ?";

		String historySQL = "INSERT INTO booking_status_history "
				+ "(booking_id, old_status, new_status, changed_by, remarks) " + "VALUES (?, ?, ?, ?, ?)";

		try (Connection con = DBConnection.getConnection()) {

			con.setAutoCommit(false);

			try {

				String oldStatus;

// Step 1: Get existing booking status
				try (PreparedStatement ps = con.prepareStatement(selectSQL)) {

					ps.setLong(1, bookingId);
					ps.setLong(2, providerId);

					try (ResultSet rs = ps.executeQuery()) {

						if (!rs.next()) {
							con.rollback();
							return false;
						}

						oldStatus = rs.getString("booking_status");
					}
				}

// Step 2: Validate status transition
				boolean validTransition = switch (oldStatus) {

				case "PENDING" -> "ACCEPTED".equals(newStatus) || "REJECTED".equals(newStatus);

				case "ACCEPTED" -> "IN_PROGRESS".equals(newStatus);

				case "IN_PROGRESS" -> "COMPLETED".equals(newStatus);

				default -> false;
				};

				if (!validTransition) {
					con.rollback();
					return false;
				}

// Step 3: Update booking status
				try (PreparedStatement ps = con.prepareStatement(updateSQL)) {

					ps.setString(1, newStatus);
					ps.setLong(2, bookingId);
					ps.setLong(3, providerId);

					ps.executeUpdate();
				}

// Step 4: Save status history
				try (PreparedStatement ps = con.prepareStatement(historySQL)) {

					ps.setLong(1, bookingId);
					ps.setString(2, oldStatus);
					ps.setString(3, newStatus);
					ps.setLong(4, changedBy);
					ps.setString(5, "Booking status updated by provider.");

					ps.executeUpdate();
				}

// Step 5: Commit transaction
				con.commit();

				return true;

			} catch (SQLException e) {

				con.rollback();
				throw e;
			}
		}
	}

	public List<Booking> getBookingsByCustomerId(Long customerId) throws SQLException {

		List<Booking> bookings = new ArrayList<>();

		String sql = "SELECT b.*, ps.service_description " + "FROM bookings b " + "JOIN provider_services ps "
				+ "ON b.service_id = ps.service_id " + "WHERE b.customer_id = ? " + "ORDER BY b.created_at DESC";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setLong(1, customerId);

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					Booking booking = new Booking();

					booking.setBookingId(rs.getLong("booking_id"));
					booking.setCustomerId(rs.getLong("customer_id"));
					booking.setProviderId(rs.getLong("provider_id"));
					booking.setServiceId(rs.getLong("service_id"));

					booking.setBookingDate(rs.getDate("booking_date").toLocalDate());

					booking.setBookingTime(rs.getTime("booking_time").toLocalTime());

					booking.setServiceAddress(rs.getString("service_address"));

					booking.setCustomerNotes(rs.getString("customer_notes"));

					booking.setTotalAmount(rs.getBigDecimal("total_amount"));

					booking.setBookingStatus(rs.getString("booking_status"));

					booking.setServiceDescription(rs.getString("service_description"));

					booking.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());

					bookings.add(booking);
				}
			}
		}

		return bookings;
	}
}