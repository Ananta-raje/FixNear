package com.fixnear.controller;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.fixnear.model.CustomerProfile;
import com.fixnear.service.ProfileService;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private ProfileService profileService;

	@Override
	public void init() throws ServletException {
		profileService = new ProfileService();
	}

	// Display customer profile
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("userId") == null
				|| !"CUSTOMER".equals(session.getAttribute("role"))) {

			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}

		try {

			Long userId = (Long) session.getAttribute("userId");

			CustomerProfile profile = profileService.getProfile(userId);

			if (profile == null) {
				response.sendError(HttpServletResponse.SC_NOT_FOUND, "Customer profile not found.");
				return;
			}

			request.setAttribute("profile", profile);

			request.getRequestDispatcher("/customer-profile.jsp").forward(request, response);

		} catch (SQLException e) {
			throw new ServletException("Unable to retrieve customer profile.", e);
		}
	}

	// Update customer profile
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("userId") == null
				|| !"CUSTOMER".equals(session.getAttribute("role"))) {

			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}

		try {

			Long userId = (Long) session.getAttribute("userId");

			CustomerProfile profile = new CustomerProfile();

			profile.setUserId(userId);
			profile.setFullName(request.getParameter("fullName"));
			profile.setMobile(request.getParameter("mobile"));
			profile.setAddress(request.getParameter("address"));
			profile.setCity(request.getParameter("city"));
			profile.setState(request.getParameter("state"));
			profile.setPincode(request.getParameter("pincode"));

			profileService.updateProfile(profile);

			// Update the name stored in the session
			session.setAttribute("fullName", profile.getFullName());

			response.sendRedirect(request.getContextPath() + "/profile?success=updated");

		} catch (IllegalArgumentException e) {

			request.setAttribute("errorMessage", e.getMessage());

			doGet(request, response);

		} catch (SQLException e) {

			throw new ServletException("Unable to update customer profile.", e);
		}
	}
}