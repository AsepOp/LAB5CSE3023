<%-- Import the JSTL core taglib directive at the very top --%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Employee Payroll Display</title>
    <style>
        /* Simple table styling for a neat layout */
        table { border-collapse: collapse; width: 60%; margin: 20px auto; font-family: sans-serif;}
        th, td { border: 1px solid #ccc; padding: 10px; text-align: center; }
        th { background-color: #f4f4f4; }
    </style>
</head>
<body>
    <h2 style="text-align: center;">Employee Payroll Information</h2>

    <table>
        <tr>
            <th>Employee ID</th>
            <th>Name</th>
            <th>Department</th>
            <th>Basic Salary (RM)</th>
            <th>Status</th>
        </tr>

        <%-- Use c:forEach to iterate through the employeeList --%>
        <c:forEach var="emp" items="${employeeList}">
            <tr>
                <td>${emp.empId}</td>
                <td>${emp.name}</td>
                <td>${emp.department}</td>
                <td>${emp.basicSalary}</td>
                
                <%-- Logic Challenge: Use c:choose, c:when, c:otherwise --%>
                <td>
                    <c:choose>
                        <c:when test="${emp.basicSalary >= 3000}">
                            <span style="color: green; font-weight: bold;">Senior</span>
                        </c:when>
                        <c:otherwise>
                            <span style="color: blue;">Junior</span>
                        </c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
