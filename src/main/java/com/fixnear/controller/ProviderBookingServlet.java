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

@WebServlet("/provider/bookings")
public class ProviderBookingServlet extends HttpServlet {

	private final BookingService bookingService = new BookingService();

	private final ProviderServiceManagementService providerService = new ProviderServiceManagementService();

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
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

			request.setAttribute("bookings", bookingService.getBookingsByProviderId(providerId));

			request.getRequestDispatcher("/provider-bookings.jsp").forward(request, response);

		} catch (SQLException e) {
			throw new ServletException("Unable to load provider bookings.", e);
		}
	}
}