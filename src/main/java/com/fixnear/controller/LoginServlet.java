package com.fixnear.controller;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.fixnear.model.User;
import com.fixnear.service.LoginService;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private LoginService loginService;

	@Override
	public void init() throws ServletException {
		loginService = new LoginService();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		try {

			User user = loginService.login(email, password);

			if (user == null) {

				request.setAttribute("errorMessage", "Invalid email or password, or account is inactive.");

				request.getRequestDispatcher("/login.jsp").forward(request, response);

				return;
			}

			HttpSession session = request.getSession(true);

			request.changeSessionId();

			session.setAttribute("userId", user.getUserId());
			session.setAttribute("fullName", user.getFullName());
			session.setAttribute("email", user.getEmail());
			session.setAttribute("role", user.getRole());

			session.setMaxInactiveInterval(30 * 60);

			if ("CUSTOMER".equals(user.getRole())) {

				response.sendRedirect(request.getContextPath() + "/customer-dashboard.jsp");

			} else if ("PROVIDER".equals(user.getRole())) {

				response.sendRedirect(request.getContextPath() + "/provider-dashboard.jsp");

			} else if ("ADMIN".equals(user.getRole())) {

				response.sendRedirect(request.getContextPath() + "/admin/dashboard");

			} else {

				session.invalidate();

				request.setAttribute("errorMessage", "Invalid login portal.");

				request.getRequestDispatcher("/login.jsp").forward(request, response);
			}

		} catch (IllegalArgumentException e) {

			request.setAttribute("errorMessage", e.getMessage());

			request.getRequestDispatcher("/login.jsp").forward(request, response);

		} catch (SQLException e) {

			throw new ServletException("Login failed due to a database error.", e);
		}
	}
}