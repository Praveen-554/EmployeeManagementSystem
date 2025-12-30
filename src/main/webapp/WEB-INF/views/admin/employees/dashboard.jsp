<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<html>
<head>
    <title>Dashboard - Employee Management</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 20px;
        }

        .container {
            max-width: 750px;
            margin: auto;
            background: #fff;
            padding: 25px 35px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 10px;
        }

        .stats-box {
            padding: 15px 20px;
            background: #e3f2fd;
            border-left: 5px solid #1976d2;
            border-radius: 6px;
            margin-bottom: 25px;
            font-size: 18px;
        }

        .stats-box strong {
            font-size: 22px;
            color: #0d47a1;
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
            text-align: left;
            font-size: 15px;
        }

        table td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
            font-size: 14px;
        }

        table tr:hover {
            background: #f1f7ff;
        }

        .btn {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 18px;
            background: #1976d2;
            color: #fff;
            border-radius: 6px;
            text-decoration: none;
            font-size: 16px;
            transition: 0.3s;
        }

        .btn:hover {
            background: #0d47a1;
        }
    </style>

</head>
<body>

<div class="container">

    <%
        Integer total = (Integer) request.getAttribute("total");
        if (total == null) total = 0;

        List<Map<String, Object>> deptCounts =
                (List<Map<String, Object>>) request.getAttribute("deptCounts");
    %>

    <h2>Employee Dashboard</h2>

    <div class="stats-box">
        Total Employees: <strong><%= total %></strong>
    </div>

    <h3>Employees by Department</h3>

    <table>
        <tr>
            <th>Department</th>
            <th>Count</th>
        </tr>

        <%
            if (deptCounts != null) {
                for (Map<String, Object> row : deptCounts) {
                    Object d = row.get("department");
                    Object c = row.get("cnt");
        %>

        <tr>
            <td><%= d %></td>
            <td><%= c %></td>
        </tr>

        <%
                }
            }
        %>
    </table>

    <a class="btn" href="<%= request.getContextPath() %>/admin/employees">
        View Employees → 
    </a>

</div>

</body>
</html>
