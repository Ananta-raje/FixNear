package com.fixnear.controller;

import java.io.IOException;
import java.sql.SQLException;

import com.fixnear.service.BookingService;
import com.fixnear.service.ProviderServiceManagementService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/provider/bookings/status")
public class ProviderBookingStatusServlet extends HttpServlet {

	private final BookingService bookingService = new BookingService();

	private final ProviderServiceManagementService providerService = new ProviderServiceManagementService();

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || !"PROVIDER".equals(session.getAttribute("role"))
				|| session.getAttribute("userId") == null) {

			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}

		try {
			Long userId = (Long) session.getAttribute("userId");

			Long providerId = providerService.getProviderIdByUserId(userId);

			Long bookingId = Long.parseLong(request.getParameter("bookingId"));

			String newStatus = request.getParameter("status");

			boolean updated = bookingService.updateBookingStatus(bookingId, providerId, userId, newStatus);

			if (updated) {
				response.sendRedirect(request.getContextPath() + "/provider/bookings?success=updated");
			} else {
				response.sendRedirect(request.getContextPath() + "/provider/bookings?error=invalid");
			}

		} catch (IllegalArgumentException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid booking details.");

		} catch (SQLException e) {

			throw new ServletException("Unable to update booking status.", e);
		}
	}
}