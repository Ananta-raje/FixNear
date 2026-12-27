package com.fixnear.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.fixnear.model.ServiceCategory;
import com.fixnear.util.DBConnection;

public class ServiceCategoryDAO {

    public List<ServiceCategory> getAllActiveCategories() throws SQLException {

        List<ServiceCategory> categories = new ArrayList<>();

        String sql = "SELECT * FROM service_categories "
                   + "WHERE is_active = TRUE "
                   + "ORDER BY category_name";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                ServiceCategory category = new ServiceCategory();

                category.setCategoryId(rs.getLong("category_id"));
                category.setCategoryName(rs.getString("category_name"));
                category.setDescription(rs.getString("description"));
                category.setActive(rs.getBoolean("is_active"));

                categories.add(category);
            }
        }

        return categories;
    }
}