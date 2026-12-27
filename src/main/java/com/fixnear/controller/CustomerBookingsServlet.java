package com.fixnear.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.fixnear.model.Booking;
import com.fixnear.service.CustomerBookingService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/customer/bookings")
public class CustomerBookingsServlet extends HttpServlet {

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

			Long customerId = Long.parseLong(session.getAttribute("userId").toString());

			List<Booking> bookings = customerBookingService.getBookingsByCustomerId(customerId);

			request.setAttribute("bookings", bookings);

			request.getRequestDispatcher("/customer-bookings.jsp").forward(request, response);

		} catch (NumberFormatException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid customer session.");

		} catch (IllegalArgumentException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid customer information.");

		} catch (SQLException e) {

			throw new ServletException("Unable to load customer bookings.", e);
		}
	}
}