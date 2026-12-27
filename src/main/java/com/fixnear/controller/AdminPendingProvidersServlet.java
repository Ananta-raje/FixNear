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

@WebServlet("/admin/providers/pending")
public class AdminPendingProvidersServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private AdminProviderService adminProviderService;

	@Override
	public void init() throws ServletException {
		adminProviderService = new AdminProviderService();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {

			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}

		try {

			request.setAttribute("providers", adminProviderService.getPendingProviders());

			request.getRequestDispatcher("/admin-pending-providers.jsp").forward(request, response);

		} catch (SQLException e) {

			throw new ServletException("Unable to load pending providers.", e);
		}
	}
}