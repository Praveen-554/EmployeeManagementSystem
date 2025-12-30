<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.spring.model.Employee" %>

<html>
<head>
    <title>Employee Form</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #e3f2fd, #f4f6f9);
            padding: 30px 15px;
            margin: 0;
        }

        .container {
            max-width: 720px;
            margin: auto;
            background: #ffffff;
            padding: 30px 40px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            border: 1px solid #e0e6f0;
        }

        .header-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 18px;
        }

        .header-bar h2 {
            margin: 0;
            font-size: 22px;
            color: #1f2933;
        }

        .header-subtitle {
            font-size: 13px;
            color: #7b8794;
            margin-bottom: 18px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 18px 20px;
        }

        .form-group {
            margin-bottom: 0; /* handled by grid gap */
        }

        label {
            display: block;
            font-size: 13px;
            margin-bottom: 5px;
            color: #52606d;
            font-weight: 600;
        }

        input[type="text"],
        input[type="email"],
        input[type="date"],
        select {
            width: 100%;
            padding: 9px 11px;
            border: 1px solid #cbd2e1;
            border-radius: 8px;
            font-size: 14px;
            color: #102a43;
            background-color: #f9fbff;
            transition: border-color 0.2s, box-shadow 0.2s, background-color 0.2s;
        }

        input[type="text"]::placeholder,
        input[type="email"]::placeholder {
            color: #9fb3c8;
        }

        input[type="text"]:focus,
        input[type="email"]:focus,
        input[type="date"]:focus,
        select:focus {
            border-color: #2563eb;
            background-color: #ffffff;
            outline: none;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.15);
        }

        .btn-container {
            margin-top: 24px;
            text-align: right;
        }

        .btn {
            display: inline-block;
            padding: 9px 18px;
            font-size: 14px;
            text-decoration: none;
            border-radius: 999px;
            transition: 0.2s ease-in-out;
            margin-left: 8px;
            border: none;
            cursor: pointer;
        }

        .btn-save {
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            color: #ffffff;
            box-shadow: 0 4px 10px rgba(37, 99, 235, 0.35);
        }

        .btn-save:hover {
            background: linear-gradient(135deg, #1d4ed8, #1e40af);
            box-shadow: 0 6px 14px rgba(30, 64, 175, 0.45);
            transform: translateY(-1px);
        }

        .btn-cancel {
            background: #e5e7eb;
            color: #374151;
        }

        .btn-cancel:hover {
            background: #d1d5db;
            transform: translateY(-1px);
        }

        .badge-status {
            display: inline-block;
            font-size: 11px;
            padding: 3px 8px;
            border-radius: 999px;
            background: #e0f2fe;
            color: #1d4ed8;
            margin-left: 6px;
        }

        /* 🔔 Alert styles for errors */
        .alert {
            padding: 10px 14px;
            border-radius: 8px;
            margin-bottom: 16px;
            font-size: 13px;
        }

        .alert-error {
            background: #fee2e2;
            border: 1px solid #fecaca;
            color: #b91c1c;
        }

        @media (max-width: 600px) {
            .container {
                padding: 22px 18px;
            }

            .header-bar h2 {
                font-size: 20px;
            }
        }
    </style>
</head>

<body>

<%
    Employee employee = (Employee) request.getAttribute("employee");
    if (employee == null) {
        employee = new Employee();
        employee.setStatus("ACTIVE");
    }
    String errorMessage = (String) request.getAttribute("errorMessage");
%>

<div class="container">

    <div class="header-bar">
        <h2>Employee Form</h2>
    </div>
    <div class="header-subtitle">
        Enter or update employee details. All fields marked in bold are important.
    </div>

    <% if (errorMessage != null) { %>
        <div class="alert alert-error">
            <%= errorMessage %>
        </div>
    <% } %>

    <form action="<%= request.getContextPath() %>/admin/employees/save" method="post">

        <input type="hidden" name="id" value="<%= employee.getId() %>"/>

        <div class="form-grid">

            <div class="form-group">
                <label>Emp Code</label>
                <input type="text" name="empCode"
                       placeholder="e.g., EMP001"
                       value="<%= employee.getEmpCode() != null ? employee.getEmpCode() : "" %>" required>
            </div>

            <div class="form-group">
                <label>Name</label>
                <input type="text" name="name"
                       placeholder="Full name"
                       value="<%= employee.getName() != null ? employee.getName() : "" %>" required>
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email"
                       placeholder="name@company.com"
                       value="<%= employee.getEmail() != null ? employee.getEmail() : "" %>" required>
            </div>

            <div class="form-group">
                <label>Department</label>
                <input type="text" name="department"
                       placeholder="e.g., IT, HR"
                       value="<%= employee.getDepartment() != null ? employee.getDepartment() : "" %>">
            </div>

            <div class="form-group">
                <label>Designation</label>
                <input type="text" name="designation"
                       placeholder="e.g., Software Engineer"
                       value="<%= employee.getDesignation() != null ? employee.getDesignation() : "" %>">
            </div>

            <div class="form-group">
                <label>Phone</label>
                <input type="text" name="phone"
                       placeholder="Contact number"
                       value="<%= employee.getPhone() != null ? employee.getPhone() : "" %>">
            </div>

            <div class="form-group">
                <label>Join Date</label>
                <input type="date" name="joinDate"
                       value="<%= employee.getJoinDate() != null ? employee.getJoinDate() : "" %>">
            </div>

            <div class="form-group">
                <label>Status <span class="badge-status"><%= employee.getStatus() != null ? employee.getStatus() : "ACTIVE" %></span></label>
                <select name="status">
                    <%
                        String st = employee.getStatus();
                        if (st == null) st = "ACTIVE";
                    %>
                    <option value="ACTIVE" <%= "ACTIVE".equals(st) ? "selected" : "" %>>ACTIVE</option>
                    <option value="RESIGNED" <%= "RESIGNED".equals(st) ? "selected" : "" %>>RESIGNED</option>
                    <option value="SUSPENDED" <%= "SUSPENDED".equals(st) ? "selected" : "" %>>SUSPENDED</option>
                </select>
            </div>

        </div>

        <div class="btn-container">
            <button type="submit" class="btn btn-save">Save</button>
            <a href="<%= request.getContextPath() %>/admin/employees" class="btn btn-cancel">Cancel</a>
        </div>

    </form>
</div>

</body>
</html>
