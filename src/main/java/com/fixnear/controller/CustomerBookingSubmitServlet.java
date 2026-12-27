package com.fixnear.controller;

import java.io.IOException;
import java.sql.SQLException;

import com.fixnear.service.CustomerBookingService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/customer/book-service/submit")
public class CustomerBookingSubmitServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private CustomerBookingService customerBookingService;

	@Override
	public void init() throws ServletException {
		customerBookingService = new CustomerBookingService();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || !"CUSTOMER".equals(session.getAttribute("role"))) {

			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}

		try {

			Long customerId = Long.parseLong(session.getAttribute("userId").toString());

			Long serviceId = Long.parseLong(request.getParameter("serviceId"));

			String bookingDate = request.getParameter("bookingDate");
			String bookingTime = request.getParameter("bookingTime");
			String serviceAddress = request.getParameter("serviceAddress");
			String customerNotes = request.getParameter("customerNotes");

			Long bookingId = customerBookingService.createBooking(customerId, serviceId, bookingDate, bookingTime,
					serviceAddress, customerNotes);

			response.sendRedirect(
					request.getContextPath() + "/customer/bookings?success=created&bookingId=" + bookingId);

		} catch (IllegalArgumentException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST, e.getMessage());

		} catch (SQLException e) {

			throw new ServletException("Unable to create booking.", e);
		}
	}
}