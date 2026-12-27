package com.fixnear.controller;

import java.io.IOException;
import java.sql.SQLException;

import com.fixnear.model.ProviderAvailability;
import com.fixnear.service.ProviderAvailabilityService;
import com.fixnear.service.ProviderServiceManagementService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/provider/availability/update")
public class ProviderAvailabilityUpdateServlet extends HttpServlet {

	private final ProviderAvailabilityService availabilityService = new ProviderAvailabilityService();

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

			Long availabilityId = Long.parseLong(request.getParameter("availabilityId"));

			String dayOfWeek = request.getParameter("dayOfWeek");
			String startTime = request.getParameter("startTime");
			String endTime = request.getParameter("endTime");
			String availableValue = request.getParameter("available");

			if (!"true".equals(availableValue) && !"false".equals(availableValue)) {
				throw new IllegalArgumentException("Invalid availability status.");
			}

			ProviderAvailability availability = new ProviderAvailability();

			availability.setAvailabilityId(availabilityId);
			availability.setProviderId(providerId);
			availability.setDayOfWeek(dayOfWeek);
			availability.setStartTime(startTime + ":00");
			availability.setEndTime(endTime + ":00");
			availability.setAvailable(Boolean.parseBoolean(availableValue));

			boolean updated = availabilityService.updateAvailability(availability);

			if (updated) {
				response.sendRedirect(request.getContextPath() + "/provider/availability?success=updated");
			} else {
				response.sendRedirect(request.getContextPath() + "/provider/availability?error=notfound");
			}

		} catch (IllegalArgumentException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST, e.getMessage());

		} catch (SQLException e) {

			throw new ServletException("Unable to update availability.", e);
		}
	}
}