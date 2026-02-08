<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Tracker</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div id="wrapper">
        <div id="header">
            <h2>Student Tracker</h2>
        </div>

        <div id="container">
            <div id="content">
                <input type="button" value="Add Student"
                       onclick="window.location.href='AddStudentServlet'"
                       class="add-student-button"/>

                <table>
                    <tr>
                        <th>First Name</th>
                        <th>Last Name</th>
                        <th>Email</th>
                        <th>Action</th>
                    </tr>
                    <c:forEach var="student" items="${STUDENT_LIST}">
                        <c:url var="editLink" value="EditStudentServlet">
                            <c:param name="studentId" value="${student.id}"/>
                        </c:url>
                        <c:url var="deleteLink" value="DeleteStudentServlet">
                            <c:param name="studentId" value="${student.id}"/>
                        </c:url>
                        <tr>
                            <td>${student.firstName}</td>
                            <td>${student.lastName}</td>
                            <td>${student.email}</td>
                            <td>
                                <a href="${editLink}">Edit</a>
                                |
                                <a href="${deleteLink}"
                                   onclick="if (!confirm('Are you sure you want to delete this student?')) return false;">
                                    Delete
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
