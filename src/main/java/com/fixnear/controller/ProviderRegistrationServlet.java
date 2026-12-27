package com.fixnear.controller;

import java.io.IOException;
import java.sql.SQLException;

import com.fixnear.model.User;
import com.fixnear.model.ProviderProfile;
import com.fixnear.service.ProviderRegistrationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/provider-register")
public class ProviderRegistrationServlet extends HttpServlet {

	private ProviderRegistrationService providerService;

	@Override
	public void init() throws ServletException {
		providerService = new ProviderRegistrationService();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		try {

			// Personal details
			String fullName = request.getParameter("fullName");
			String email = request.getParameter("email");
			String mobile = request.getParameter("mobile");
			String password = request.getParameter("password");

			// Business details
			String businessName = request.getParameter("businessName");
			String description = request.getParameter("description");

			int experienceYears = Integer.parseInt(request.getParameter("experienceYears"));

			// Create User object
			User user = new User();

			user.setFullName(fullName);
			user.setEmail(email);
			user.setMobile(mobile);
			user.setPasswordHash(password);
			user.setRole("PROVIDER");

			// Create ProviderProfile object
			ProviderProfile profile = new ProviderProfile();

			profile.setBusinessName(businessName);
			profile.setDescription(description);
			profile.setExperienceYears(experienceYears);

			// Register provider
			Long userId = providerService.registerProvider(user, profile);

			request.setAttribute("successMessage", "Your provider registration was successful!");

			request.setAttribute("userId", userId);

			request.getRequestDispatcher("/provider-registration-success.jsp").forward(request, response);

		} catch (IllegalArgumentException e) {

			request.setAttribute("errorMessage", e.getMessage());

			request.getRequestDispatcher("/provider-register.jsp").forward(request, response);

		} catch (SQLException e) {

			if ("23000".equals(e.getSQLState())) {

				request.setAttribute("errorMessage", "Email or mobile number is already registered.");

				request.getRequestDispatcher("/provider-register.jsp").forward(request, response);

			} else {
				throw new ServletException("Provider registration failed.", e);
			}

		}
	}
}