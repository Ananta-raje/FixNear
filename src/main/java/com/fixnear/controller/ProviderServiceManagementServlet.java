package com.fixnear.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.fixnear.model.ProviderServiceEntry;
import com.fixnear.model.ServiceCategory;
import com.fixnear.service.ProviderServiceManagementService;
import com.fixnear.service.ServiceCategoryService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/provider/services")
public class ProviderServiceManagementServlet extends HttpServlet {

	private final ProviderServiceManagementService service = new ProviderServiceManagementService();

	private final ServiceCategoryService categoryService = new ServiceCategoryService();

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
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
				response.sendError(HttpServletResponse.SC_FORBIDDEN, "Provider profile not found.");
				return;
			}

			List<ServiceCategory> categories = categoryService.getAllActiveCategories();

			List<ProviderServiceEntry> services = service.getServicesByProviderId(providerId);

			request.setAttribute("categories", categories);
			request.setAttribute("services", services);

			request.getRequestDispatcher("/provider-services.jsp").forward(request, response);

		} catch (SQLException e) {

			throw new ServletException("Unable to load provider services.", e);
		}
	}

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

			// Get provider ID from logged-in user
			Long providerId = service.getProviderIdByUserId(userId);

			if (providerId == null) {
				response.sendError(HttpServletResponse.SC_FORBIDDEN, "Provider profile not found.");
				return;
			}

			// Read form data
			Long categoryId = Long.parseLong(request.getParameter("categoryId"));

			String description = request.getParameter("serviceDescription");

			double charge = Double.parseDouble(request.getParameter("serviceCharge"));

			String chargeType = request.getParameter("chargeType");

			// Create service object
			ProviderServiceEntry providerService = new ProviderServiceEntry();

			providerService.setProviderId(providerId);
			providerService.setCategoryId(categoryId);
			providerService.setServiceDescription(description);
			providerService.setServiceCharge(charge);
			providerService.setChargeType(chargeType);

			// Save service
			service.addService(providerService);

			response.sendRedirect(request.getContextPath() + "/provider/services?success=added");

		} catch (IllegalArgumentException e) {

			request.setAttribute("errorMessage", e.getMessage());

			doGet(request, response);

		} catch (SQLException e) {

			throw new ServletException("Unable to add provider service.", e);
		}
	}
}