package com.fixnear.service;

import java.sql.SQLException;
import java.util.List;

import com.fixnear.dao.AdminProviderDAO;
import com.fixnear.model.AdminProvider;

public class AdminProviderService {

	private final AdminProviderDAO adminProviderDAO;

	public AdminProviderService() {
		this.adminProviderDAO = new AdminProviderDAO();
	}

	public List<AdminProvider> getPendingProviders() throws SQLException {
		return adminProviderDAO.getPendingProviders();
	}

	public boolean updateVerificationStatus(Long providerId, String status) throws SQLException {

		return adminProviderDAO.updateVerificationStatus(providerId, status);
	}
}