<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.spring.model.Employee" %>

<html>
<head>
    <title>Employee List</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            padding: 20px;
            margin: 0;
        }

        .container {
            max-width: 1000px;
            margin: auto;
            background: #fff;
            padding: 25px 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }

        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 15px;
        }

        .filter-form {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            align-items: center;
        }

        .filter-form label {
            font-size: 14px;
            color: #444;
        }

        .filter-form input[type="text"],
        .filter-form select {
            padding: 7px 8px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        .filter-form button {
            padding: 7px 14px;
            border-radius: 6px;
            border: none;
            background: #1976d2;
            color: #fff;
            font-size: 14px;
            cursor: pointer;
            transition: 0.3s;
        }

        .filter-form button:hover {
            background: #0d47a1;
        }

        .btn {
            display: inline-block;
            padding: 8px 14px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 14px;
            transition: 0.3s;
        }

        .btn-add {
            background: #43a047;
            color: #fff;
        }

        .btn-add:hover {
            background: #2e7d32;
        }

        .btn-link {
            color: #1976d2;
            text-decoration: none;
        }

        .btn-link:hover {
            text-decoration: underline;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        table th {
            background: #1976d2;
            color: #fff;
            padding: 10px;
            font-size: 14px;
            text-align: left;
        }

        table td {
            padding: 9px;
            border-bottom: 1px solid #e0e0e0;
            font-size: 13px;
        }

        table tr:nth-child(even) {
            background: #f9fbff;
        }

        table tr:hover {
            background: #eef4ff;
        }

        .status-badge {
            display: inline-block;
            padding: 3px 8px;
            border-radius: 10px;
            font-size: 12px;
            font-weight: bold;
        }

        .status-ACTIVE {
            background: #e8f5e9;
            color: #2e7d32;
        }

        .status-RESIGNED {
            background: #fff3e0;
            color: #ef6c00;
        }

        .status-SUSPENDED {
            background: #ffebee;
            color: #c62828;
        }

        .action-links a {
            font-size: 13px;
            margin-right: 5px;
        }

        .action-links a.delete-link {
            color: #c62828;
        }

        .status-form {
            display: inline-block;
            margin-top: 4px;
        }

        .status-form select {
            font-size: 12px;
            padding: 2px 4px;
        }

        .status-form button {
            font-size: 12px;
            padding: 3px 6px;
            border-radius: 4px;
            border: none;
            background: #1976d2;
            color: #fff;
            cursor: pointer;
            transition: 0.3s;
        }

        .status-form button:hover {
            background: #0d47a1;
        }

        .pagination {
            margin-top: 15px;
            text-align: center;
            font-size: 14px;
        }

        .pagination a {
            text-decoration: none;
            color: #1976d2;
            margin: 0 4px;
        }

        .pagination strong {
            margin: 0 4px;
        }

        .bottom-links {
            margin-top: 15px;
            text-align: right;
        }

        .bottom-links a {
            font-size: 14px;
            text-decoration: none;
            color: #1976d2;
        }

        .bottom-links a:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

<%
    List<Employee> employees = (List<Employee>) request.getAttribute("employees");
    String department = (String) request.getAttribute("department");
    String status = (String) request.getAttribute("status");
    Integer currentPage = (Integer) request.getAttribute("currentPage");
    Integer totalPages = (Integer) request.getAttribute("totalPages");
    Integer pageSize = (Integer) request.getAttribute("pageSize");

    if (department == null) department = "";
    if (status == null) status = "";
    if (currentPage == null) currentPage = 1;
    if (totalPages == null) totalPages = 1;
    if (pageSize == null) pageSize = 10;
%>

<div class="container">

    <h2>Employees</h2>

    <div class="top-bar">

        <form class="filter-form" method="get" action="<%= request.getContextPath() %>/admin/employees">
            <label>Department:</label>
            <input type="text" name="department" value="<%= department %>"/>

            <label>Status:</label>
            <select name="status">
                <option value="" <%= status.equals("") ? "selected" : "" %>>All</option>
                <option value="ACTIVE" <%= status.equals("ACTIVE") ? "selected" : "" %>>ACTIVE</option>
                <option value="RESIGNED" <%= status.equals("RESIGNED") ? "selected" : "" %>>RESIGNED</option>
                <option value="SUSPENDED" <%= status.equals("SUSPENDED") ? "selected" : "" %>>SUSPENDED</option>
            </select>

            <button type="submit">Filter</button>
        </form>

        <a href="<%= request.getContextPath() %>/admin/employees/add" class="btn btn-add">
            + Add Employee
        </a>
    </div>

    <table>
        <tr>
            <th>ID</th>
            <th>Emp Code</th>
            <th>Name</th>
            <th>Email</th>
            <th>Department</th>
            <th>Designation</th>
            <th>Phone</th>
            <th>Join Date</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>

        <%
            if (employees != null) {
                for (Employee e : employees) {
                    String st = e.getStatus();
                    if (st == null) st = "";
        %>
        <tr>
            <td><%= e.getId() %></td>
            <td><%= e.getEmpCode() %></td>
            <td><%= e.getName() %></td>
            <td><%= e.getEmail() %></td>
            <td><%= e.getDepartment() %></td>
            <td><%= e.getDesignation() %></td>
            <td><%= e.getPhone() %></td>
            <td><%= e.getJoinDate() %></td>
            <td>
                <span class="status-badge status-<%= st %>"><%= st %></span>
            </td>
            <td>
                <div class="action-links">
                    <a class="btn-link"
                       href="<%= request.getContextPath() %>/admin/employees/edit?id=<%= e.getId() %>">Edit</a>
                    |
                    <a class="btn-link delete-link"
                       href="<%= request.getContextPath() %>/admin/employees/delete?id=<%= e.getId() %>"
                       onclick="return confirm('Delete this employee?');">Delete</a>
                </div>

                <form class="status-form"
                      action="<%= request.getContextPath() %>/admin/employees/status"
                      method="post">
                    <input type="hidden" name="id" value="<%= e.getId() %>"/>
                    <select name="status">
                        <option value="ACTIVE" <%= "ACTIVE".equals(e.getStatus()) ? "selected" : "" %>>ACTIVE</option>
                        <option value="RESIGNED" <%= "RESIGNED".equals(e.getStatus()) ? "selected" : "" %>>RESIGNED</option>
                        <option value="SUSPENDED" <%= "SUSPENDED".equals(e.getStatus()) ? "selected" : "" %>>SUSPENDED</option>
                    </select>
                    <button type="submit">Change</button>
                </form>
            </td>
        </tr>
        <%
                }
            }
        %>
    </table>

    <%
        if (totalPages > 1) {
    %>
    <div class="pagination">
        Pages:
        <%
            for (int i = 1; i <= totalPages; i++) {
                if (i == currentPage) {
        %>
                <strong><%= i %></strong>
        <%
                } else {
        %>
                <a href="<%= request.getContextPath() %>/admin/employees?page=<%= i %>&size=<%= pageSize %>"><%= i %></a>
        <%
                }
            }
        %>
    </div>
    <%
        }
    %>

    <div class="bottom-links">
        <a href="<%= request.getContextPath() %>/admin/employees/dashboard">
            ← Back to Dashboard
        </a>
    </div>

</div>

</body>
</html>
