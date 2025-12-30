package com.spring.service;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Service;

import com.spring.model.Employee;

@Service
public class EmployeeService {

    @Autowired
    private JdbcTemplate template;

    class EmployeeMapper implements RowMapper<Employee> {
        @Override
        public Employee mapRow(ResultSet rs, int rowNum) throws SQLException {
            Employee e = new Employee();
            e.setId(rs.getInt("id"));
            e.setEmpCode(rs.getString("emp_code"));
            e.setName(rs.getString("name"));
            e.setEmail(rs.getString("email"));
            e.setDepartment(rs.getString("department"));
            e.setDesignation(rs.getString("designation"));
            e.setPhone(rs.getString("phone"));
            e.setJoinDate(rs.getString("join_date"));
            e.setStatus(rs.getString("status"));
            e.setCreatedAt(rs.getString("created_at"));
            return e;
        }
    }

    // List with pagination
    public List<Employee> getAll(int offset, int limit) {
        String sql = "SELECT * FROM employee ORDER BY id DESC LIMIT ?, ?";
        return template.query(sql, new Object[]{offset, limit}, new EmployeeMapper());
    }

    public Employee getById(int id) {
        String sql = "SELECT * FROM employee WHERE id=?";
        return template.queryForObject(sql, new Object[]{id}, new EmployeeMapper());
    }

    public Employee getByEmpCode(String empCode) {
        String sql = "SELECT * FROM employee WHERE emp_code=?";
        return template.queryForObject(sql, new Object[]{empCode}, new EmployeeMapper());
    }

    // Insert / update (exceptions will be thrown if duplicates, etc.)
    public void save(Employee e) {
        if (e.getId() == 0) {
            String sql = "INSERT INTO employee " +
                    "(emp_code, name, email, department, designation, phone, join_date, status) " +
                    "VALUES (?,?,?,?,?,?,?,?)";
            template.update(sql,
                    e.getEmpCode(),
                    e.getName(),
                    e.getEmail(),
                    e.getDepartment(),
                    e.getDesignation(),
                    e.getPhone(),
                    e.getJoinDate(),
                    (e.getStatus() == null || e.getStatus().isEmpty()) ? "ACTIVE" : e.getStatus()
            );
        } else {
            String sql = "UPDATE employee SET " +
                    "emp_code=?, name=?, email=?, department=?, designation=?, phone=?, join_date=?, status=? " +
                    "WHERE id=?";
            template.update(sql,
                    e.getEmpCode(),
                    e.getName(),
                    e.getEmail(),
                    e.getDepartment(),
                    e.getDesignation(),
                    e.getPhone(),
                    e.getJoinDate(),
                    e.getStatus(),
                    e.getId()
            );
        }
    }

    public void delete(int id) {
        String sql = "DELETE FROM employee WHERE id=?";
        template.update(sql, id);
    }

    public void changeStatus(int id, String status) {
        String sql = "UPDATE employee SET status=? WHERE id=?";
        template.update(sql, status, id);
    }

    public List<Employee> filter(String department, String status) {
        String sql = "SELECT * FROM employee " +
                "WHERE (? = '' OR department = ?) " +
                "AND (? = '' OR status = ?) " +
                "ORDER BY id DESC";
        return template.query(sql,
                new Object[]{department, department, status, status},
                new EmployeeMapper());
    }

    // For dashboard
    public int getTotalCount() {
        String sql = "SELECT COUNT(*) FROM employee";
        return template.queryForObject(sql, Integer.class);
    }

    public List<Map<String, Object>> getDepartmentCounts() {
        String sql = "SELECT department, COUNT(*) AS cnt FROM employee GROUP BY department";
        return template.queryForList(sql);
    }
}
