package com.fixnear.controller;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.fixnear.service.UserService;

@WebServlet("/register")
public class RegistrationServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private UserService userService;

	@Override
	public void init() throws ServletException {

		userService = new UserService();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		String fullName = request.getParameter("fullName");
		String email = request.getParameter("email");
		String mobile = request.getParameter("mobile");
		String password = request.getParameter("password");

		try {

			Long userId = userService.registerUser(fullName, email, mobile, password, "CUSTOMER");

			request.setAttribute("successMessage", "Registration successful! Your User ID is " + userId);

			request.getRequestDispatcher("/registration-success.jsp").forward(request, response);

		} catch (IllegalArgumentException e) {

			request.setAttribute("errorMessage", e.getMessage());

			request.getRequestDispatcher("/customer-register.jsp").forward(request, response);

		} catch (SQLException e) {

			if ("23000".equals(e.getSQLState())) {

				request.setAttribute("errorMessage", "Email or mobile number is already registered.");

				request.getRequestDispatcher("/customer-register.jsp").forward(request, response);

			} else {

				throw new ServletException("Registration failed due to a database error.", e);
			}
		}
	}
}