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

@WebServlet("/provider/availability/edit")
public class ProviderAvailabilityEditServlet extends HttpServlet {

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

			Long availabilityId = Long.parseLong(request.getParameter("availabilityId"));

			ProviderAvailability availability = availabilityService.getAvailabilityById(availabilityId, providerId);

			if (availability == null) {
				response.sendError(HttpServletResponse.SC_NOT_FOUND, "Availability record not found.");
				return;
			}

			request.setAttribute("availability", availability);

			request.getRequestDispatcher("/edit-provider-availability.jsp").forward(request, response);

		} catch (NumberFormatException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid availability ID.");

		} catch (SQLException e) {

			throw new ServletException("Unable to load availability.", e);
		}
	}
}