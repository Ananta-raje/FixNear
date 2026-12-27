package com.fixnear.service;

import java.sql.SQLException;
import java.util.List;

import com.fixnear.dao.ServiceCategoryDAO;
import com.fixnear.model.ServiceCategory;

public class ServiceCategoryService {

    private final ServiceCategoryDAO categoryDAO;

    public ServiceCategoryService() {
        this.categoryDAO = new ServiceCategoryDAO();
    }

    public List<ServiceCategory> getAllActiveCategories() throws SQLException {

        return categoryDAO.getAllActiveCategories();
    }
}