package com.fixnear.controller;

import java.io.IOException;
import java.sql.SQLException;

import com.fixnear.model.ProviderServiceEntry;
import com.fixnear.service.ProviderServiceManagementService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/provider/services/update")
public class ProviderServiceUpdateServlet extends HttpServlet {

	private final ProviderServiceManagementService service = new ProviderServiceManagementService();

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("userId") == null
				|| !"PROVIDER".equals(session.getAttribute("role"))) {

			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}

		try {

			Long userId = (Long) session.getAttribute("userId");

			Long providerId = service.getProviderIdByUserId(userId);

			if (providerId == null) {
				response.sendError(HttpServletResponse.SC_FORBIDDEN);
				return;
			}

			Long serviceId = Long.parseLong(request.getParameter("serviceId"));

			Long categoryId = Long.parseLong(request.getParameter("categoryId"));

			String description = request.getParameter("serviceDescription");

			double charge = Double.parseDouble(request.getParameter("serviceCharge"));

			String chargeType = request.getParameter("chargeType");

			ProviderServiceEntry providerService = new ProviderServiceEntry();

			providerService.setServiceId(serviceId);
			providerService.setProviderId(providerId);
			providerService.setCategoryId(categoryId);
			providerService.setServiceDescription(description);
			providerService.setServiceCharge(charge);
			providerService.setChargeType(chargeType);

			boolean updated = service.updateService(providerService);

			if (updated) {

				response.sendRedirect(request.getContextPath() + "/provider/services?success=updated");

			} else {

				response.sendRedirect(request.getContextPath() + "/provider/services?error=notfound");
			}

		} catch (NumberFormatException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid numeric input.");

		} catch (IllegalArgumentException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST, e.getMessage());

		} catch (SQLException e) {

			throw new ServletException("Unable to update provider service.", e);
		}
	}
}