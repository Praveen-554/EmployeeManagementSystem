package com.spring.controller;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataAccessException;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.spring.model.Employee;
import com.spring.service.EmployeeService;

@Controller
public class EmployeeController {

    @Autowired
    private EmployeeService service;

    // Dashboard
    @GetMapping("/admin/employees/dashboard")
    public ModelAndView dashboard() {
        int total = service.getTotalCount();
        List<Map<String, Object>> deptCounts = service.getDepartmentCounts();

        ModelAndView mv = new ModelAndView("admin/employees/dashboard");
        mv.addObject("total", total);
        mv.addObject("deptCounts", deptCounts);
        return mv;
    }

    // List (with optional filter + pagination)
    @GetMapping("/admin/employees")
    public ModelAndView list(
            @RequestParam(name = "department", required = false, defaultValue = "") String department,
            @RequestParam(name = "status", required = false, defaultValue = "") String status,
            @RequestParam(name = "page", required = false, defaultValue = "1") int page,
            @RequestParam(name = "size", required = false, defaultValue = "10") int size
    ) {
        List<Employee> list;
        int totalPages = 1;

        boolean hasFilter = (department != null && !department.isEmpty())
                         || (status != null && !status.isEmpty());

        if (hasFilter) {
            list = service.filter(department, status);
        } else {
            int total = service.getTotalCount();
            if (size <= 0) size = 10;
            if (page <= 0) page = 1;

            totalPages = (int) Math.ceil((double) total / size);
            if (totalPages == 0) totalPages = 1;
            if (page > totalPages) page = totalPages;

            int offset = (page - 1) * size;
            list = service.getAll(offset, size);
        }

        ModelAndView mv = new ModelAndView("admin/employees/list");
        mv.addObject("employees", list);
        mv.addObject("department", department);
        mv.addObject("status", status);
        mv.addObject("currentPage", page);
        mv.addObject("totalPages", totalPages);
        mv.addObject("pageSize", size);
        return mv;
    }

    // Add form
    @GetMapping("/admin/employees/add")
    public ModelAndView addForm() {
        Employee emp = new Employee();
        emp.setStatus("ACTIVE");
        return new ModelAndView("admin/employees/form", "employee", emp);
    }

    // Edit form
    @GetMapping("/admin/employees/edit")
    public ModelAndView edit(@RequestParam("id") int id) {
        Employee emp = service.getById(id);
        return new ModelAndView("admin/employees/form", "employee", emp);
    }

    // Save (insert or update) WITH error handling displayed in form
    @PostMapping("/admin/employees/save")
    public ModelAndView save(@ModelAttribute("employee") Employee emp,
                             RedirectAttributes ra) {

        boolean isNew = (emp.getId() == 0);

        try {
            service.save(emp);

            if (isNew) {
                ra.addFlashAttribute("msg", "Employee created successfully.");
            } else {
                ra.addFlashAttribute("msg", "Employee updated successfully.");
            }

            // ✅ On success: redirect to list page (flash message shown there)
            return new ModelAndView("redirect:/admin/employees");

        } catch (DuplicateKeyException ex) {
            // ✅ MySQL duplicate key (unique constraint) error
            String rootMsg = ex.getRootCause() != null ? ex.getRootCause().getMessage() : "";

            String errorMessage;
            if (rootMsg.contains("emp_code")) {
                errorMessage = "Employee code already exists. Please use a different Emp Code.";
            } else if (rootMsg.contains("email")) {
                errorMessage = "Email already exists. Please use a different Email.";
            } else {
                errorMessage = "Duplicate value found. Please use unique values.";
            }

            ModelAndView mv = new ModelAndView("admin/employees/form");
            mv.addObject("employee", emp);
            mv.addObject("errorMessage", errorMessage);
            return mv;

        } catch (DataIntegrityViolationException ex) {
            // ✅ Other constraint violations
            ModelAndView mv = new ModelAndView("admin/employees/form");
            mv.addObject("employee", emp);
            mv.addObject("errorMessage", "Invalid data or constraint violation. Please check the fields and try again.");
            return mv;

        } catch (DataAccessException ex) {
            // ✅ Any other DB-related issue
            ModelAndView mv = new ModelAndView("admin/employees/form");
            mv.addObject("employee", emp);
            mv.addObject("errorMessage", "Database error while saving employee. Please try again.");
            return mv;

        } catch (Exception ex) {
            // ✅ Fallback for unexpected errors
            ModelAndView mv = new ModelAndView("admin/employees/form");
            mv.addObject("employee", emp);
            mv.addObject("errorMessage", "Unexpected error: " + ex.getMessage());
            return mv;
        }
    }

    // Delete with success message
    @GetMapping("/admin/employees/delete")
    public String delete(@RequestParam("id") int id, RedirectAttributes ra) {
        service.delete(id);
        ra.addFlashAttribute("msg", "Employee deleted successfully.");
        return "redirect:/admin/employees";
    }

    // Change status
    @PostMapping("/admin/employees/status")
    public String status(@RequestParam("id") int id,
                         @RequestParam("status") String status) {
        service.changeStatus(id, status);
        return "redirect:/admin/employees";
    }
}
