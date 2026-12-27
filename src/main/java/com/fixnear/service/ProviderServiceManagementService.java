package com.fixnear.service;

import java.sql.SQLException;
import java.util.List;

import com.fixnear.dao.ProviderServiceManagementDAO;
import com.fixnear.model.ProviderServiceEntry;

public class ProviderServiceManagementService {

	private final ProviderServiceManagementDAO serviceDAO = new ProviderServiceManagementDAO();

	public boolean addService(ProviderServiceEntry service) throws SQLException {

		if (service == null) {
			throw new IllegalArgumentException("Service is required.");
		}

		if (service.getProviderId() == null || service.getProviderId() <= 0) {
			throw new IllegalArgumentException("Invalid provider.");
		}

		if (service.getCategoryId() == null || service.getCategoryId() <= 0) {
			throw new IllegalArgumentException("Please select a category.");
		}

		if (service.getServiceDescription() == null || service.getServiceDescription().trim().length() < 10) {
			throw new IllegalArgumentException("Description must contain at least 10 characters.");
		}

		if (service.getServiceCharge() <= 0) {
			throw new IllegalArgumentException("Service charge must be greater than zero.");
		}

		if (!"FIXED".equals(service.getChargeType()) && !"HOURLY".equals(service.getChargeType())
				&& !"STARTING_FROM".equals(service.getChargeType())) {
			throw new IllegalArgumentException("Invalid charge type.");
		}

		service.setServiceDescription(service.getServiceDescription().trim());

		return serviceDAO.addService(service);
	}

	public List<ProviderServiceEntry> getServicesByProviderId(Long providerId) throws SQLException {

		if (providerId == null || providerId <= 0) {
			throw new IllegalArgumentException("Invalid provider.");
		}

		return serviceDAO.getServicesByProviderId(providerId);
	}

	public Long getProviderIdByUserId(Long userId) throws SQLException {

		if (userId == null || userId <= 0) {
			throw new IllegalArgumentException("Invalid user ID.");
		}

		return serviceDAO.getProviderIdByUserId(userId);
	}

	public boolean updateService(ProviderServiceEntry service) throws SQLException {

		if (service == null) {
			throw new IllegalArgumentException("Service is required.");
		}

		if (service.getServiceId() == null || service.getServiceId() <= 0) {
			throw new IllegalArgumentException("Invalid service ID.");
		}

		if (service.getProviderId() == null || service.getProviderId() <= 0) {
			throw new IllegalArgumentException("Invalid provider.");
		}

		if (service.getCategoryId() == null || service.getCategoryId() <= 0) {
			throw new IllegalArgumentException("Please select a category.");
		}

		if (service.getServiceDescription() == null || service.getServiceDescription().trim().length() < 10) {
			throw new IllegalArgumentException("Description must contain at least 10 characters.");
		}

		if (!Double.isFinite(service.getServiceCharge()) || service.getServiceCharge() <= 0) {
			throw new IllegalArgumentException("Service charge must be greater than zero.");
		}

		if (!"FIXED".equals(service.getChargeType()) && !"HOURLY".equals(service.getChargeType())
				&& !"STARTING_FROM".equals(service.getChargeType())) {
			throw new IllegalArgumentException("Invalid charge type.");
		}

		service.setServiceDescription(service.getServiceDescription().trim());

		return serviceDAO.updateService(service);
	}

	public ProviderServiceEntry getServiceById(Long serviceId, Long providerId) throws SQLException {

		if (serviceId == null || serviceId <= 0) {
			throw new IllegalArgumentException("Invalid service ID.");
		}

		if (providerId == null || providerId <= 0) {
			throw new IllegalArgumentException("Invalid provider ID.");
		}

		return serviceDAO.getServiceById(serviceId, providerId);
	}

	public boolean deactivateService(Long serviceId, Long providerId) throws SQLException {

		if (serviceId == null || serviceId <= 0) {
			throw new IllegalArgumentException("Invalid service ID.");
		}

		if (providerId == null || providerId <= 0) {
			throw new IllegalArgumentException("Invalid provider ID.");
		}

		return serviceDAO.deactivateService(serviceId, providerId);
	}

	public boolean activateService(Long serviceId, Long providerId) throws SQLException {

		if (serviceId == null || serviceId <= 0) {
			throw new IllegalArgumentException("Invalid service ID.");
		}

		if (providerId == null || providerId <= 0) {
			throw new IllegalArgumentException("Invalid provider ID.");
		}

		return serviceDAO.activateService(serviceId, providerId);
	}
}