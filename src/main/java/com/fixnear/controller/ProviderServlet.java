package com.fixnear.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.fixnear.model.ProviderService;
import com.fixnear.service.ProviderServiceService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/providers")
public class ProviderServlet extends HttpServlet {

	private ProviderServiceService providerService;

	@Override
	public void init() throws ServletException {
		providerService = new ProviderServiceService();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		try {

			String categoryIdParam = request.getParameter("categoryId");

			if (categoryIdParam == null || categoryIdParam.isBlank()) {
				response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Category ID is required.");
				return;
			}

			Long categoryId = Long.parseLong(categoryIdParam);

			List<ProviderService> providers = providerService.getProvidersByCategory(categoryId);

			request.setAttribute("providers", providers);
			request.setAttribute("categoryId", categoryId);

			request.getRequestDispatcher("/providers.jsp").forward(request, response);

		} catch (IllegalArgumentException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid category ID.");

		} catch (SQLException e) {

			throw new ServletException("Unable to load service providers.", e);
		}
	}
}