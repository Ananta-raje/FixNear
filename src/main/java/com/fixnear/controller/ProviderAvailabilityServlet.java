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

@WebServlet("/provider/availability")
public class ProviderAvailabilityServlet extends HttpServlet {

	private final ProviderAvailabilityService availabilityService = new ProviderAvailabilityService();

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

			request.setAttribute("availabilityList", availabilityService.getAvailabilityByProviderId(providerId));

			request.getRequestDispatcher("/provider-availability.jsp").forward(request, response);

		} catch (SQLException e) {
			throw new ServletException("Unable to load provider availability.", e);
		}
	}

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

			String dayOfWeek = request.getParameter("dayOfWeek");
			String startTime = request.getParameter("startTime");
			String endTime = request.getParameter("endTime");

			ProviderAvailability availability = new ProviderAvailability();

			availability.setProviderId(providerId);
			availability.setDayOfWeek(dayOfWeek);

			// HTML time input returns HH:mm.
			// Convert it to HH:mm:ss for JDBC.
			availability.setStartTime(startTime + ":00");
			availability.setEndTime(endTime + ":00");

			availability.setAvailable(true);

			boolean added = availabilityService.addAvailability(availability);

			if (added) {
				response.sendRedirect(request.getContextPath() + "/provider/availability?success=added");
			} else {
				request.setAttribute("errorMessage", "Unable to add availability.");

				doGet(request, response);
			}

		} catch (IllegalArgumentException e) {

			request.setAttribute("errorMessage", e.getMessage());
			doGet(request, response);

		} catch (SQLException e) {

			throw new ServletException("Unable to save provider availability.", e);
		}
	}
}