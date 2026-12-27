package com.fixnear.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.fixnear.model.ServiceCategory;
import com.fixnear.service.ServiceCategoryService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/services")
public class ServiceCategoryServlet extends HttpServlet {

	private ServiceCategoryService categoryService;

	@Override
	public void init() throws ServletException {
		categoryService = new ServiceCategoryService();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		try {

			List<ServiceCategory> categories = categoryService.getAllActiveCategories();
			System.out.println("Total categories fetched: " + categories.size());

			request.setAttribute("categories", categories);

			request.getRequestDispatcher("/services.jsp").forward(request, response);

		} catch (SQLException e) {

			throw new ServletException("Unable to load service categories.", e);
		}
	}
}