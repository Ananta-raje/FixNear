package com.fixnear.controller;

import java.io.IOException;
import java.sql.SQLException;

import com.fixnear.model.ProviderService;
import com.fixnear.service.CustomerBookingService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/customer/book-service")
public class CustomerBookingFormServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private CustomerBookingService customerBookingService;

	@Override
	public void init() throws ServletException {
		customerBookingService = new CustomerBookingService();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || !"CUSTOMER".equals(session.getAttribute("role"))) {

			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}

		try {

			String serviceIdParam = request.getParameter("serviceId");

			Long serviceId = Long.parseLong(serviceIdParam);

			ProviderService service = customerBookingService.getServiceForBooking(serviceId);

			if (service == null) {
				response.sendError(HttpServletResponse.SC_NOT_FOUND, "Service is unavailable.");
				return;
			}

			request.setAttribute("service", service);

			request.getRequestDispatcher("/customer-book-service.jsp").forward(request, response);

		} catch (IllegalArgumentException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid service ID.");

		} catch (SQLException e) {

			throw new ServletException("Unable to load service details.", e);
		}
	}
}