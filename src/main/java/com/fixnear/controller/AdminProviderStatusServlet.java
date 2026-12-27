package com.fixnear.controller;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.fixnear.service.AdminProviderService;

@WebServlet("/admin/providers/status")
public class AdminProviderStatusServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private AdminProviderService adminProviderService;

	@Override
	public void init() throws ServletException {
		adminProviderService = new AdminProviderService();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {

			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}

		try {

			String providerIdParam = request.getParameter("providerId");
			String status = request.getParameter("status");

			Long providerId = Long.parseLong(providerIdParam);

			boolean updated = adminProviderService.updateVerificationStatus(providerId, status);

			if (updated) {

				if ("VERIFIED".equals(status)) {

					response.sendRedirect(request.getContextPath() + "/admin/providers/pending?success=verified");

				} else {

					response.sendRedirect(request.getContextPath() + "/admin/providers/pending?success=rejected");
				}

			} else {

				response.sendRedirect(request.getContextPath() + "/admin/providers/pending?error=notupdated");
			}

		} catch (IllegalArgumentException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid provider information.");

		} catch (SQLException e) {

			throw new ServletException("Unable to update provider verification status.", e);
		}
	}
}