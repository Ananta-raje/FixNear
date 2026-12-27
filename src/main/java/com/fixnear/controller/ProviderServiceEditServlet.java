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

@WebServlet("/provider/services/edit")
public class ProviderServiceEditServlet extends HttpServlet {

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
				response.sendError(HttpServletResponse.SC_FORBIDDEN);
				return;
			}

			Long serviceId = Long.parseLong(request.getParameter("serviceId"));

			ProviderServiceEntry providerService = service.getServiceById(serviceId, providerId);

			if (providerService == null) {
				response.sendError(HttpServletResponse.SC_NOT_FOUND, "Service not found.");
				return;
			}

			List<ServiceCategory> categories = categoryService.getAllActiveCategories();

			request.setAttribute("providerService", providerService);
			request.setAttribute("categories", categories);

			request.getRequestDispatcher("/edit-provider-service.jsp").forward(request, response);

		} catch (NumberFormatException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid service ID.");

		} catch (IllegalArgumentException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST, e.getMessage());

		} catch (SQLException e) {

			throw new ServletException("Unable to load service details.", e);
		}
	}
}