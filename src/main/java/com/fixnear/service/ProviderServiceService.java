package com.fixnear.service;

import java.sql.SQLException;
import java.util.List;

import com.fixnear.dao.ProviderServiceDAO;
import com.fixnear.model.ProviderService;

public class ProviderServiceService {

	private final ProviderServiceDAO providerServiceDAO;

	public ProviderServiceService() {
		this.providerServiceDAO = new ProviderServiceDAO();
	}

	public List<ProviderService> getProvidersByCategory(Long categoryId) throws SQLException {

		if (categoryId == null || categoryId <= 0) {
			throw new IllegalArgumentException("Invalid category ID.");
		}

		return providerServiceDAO.getProvidersByCategory(categoryId);
	}
}