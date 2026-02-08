<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Student</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/add-student-style.css">
</head>
<body>
    <div id="wrapper">
        <div id="header">
            <h2>Student Tracker</h2>
        </div>

        <div id="container">
            <h3>Edit Student</h3>

            <form action="EditStudentServlet" method="POST">
                <input type="hidden" name="studentId" value="${THE_STUDENT.id}"/>

                <table>
                    <tr>
                        <td><label>First Name:</label></td>
                        <td><input type="text" name="firstName" value="${THE_STUDENT.firstName}" required/></td>
                    </tr>
                    <tr>
                        <td><label>Last Name:</label></td>
                        <td><input type="text" name="lastName" value="${THE_STUDENT.lastName}" required/></td>
                    </tr>
                    <tr>
                        <td><label>Email:</label></td>
                        <td><input type="email" name="email" value="${THE_STUDENT.email}" required/></td>
                    </tr>
                    <tr>
                        <td><label></label></td>
                        <td>
                            <input type="submit" value="Save" class="save"/>
                            <input type="button" value="Cancel"
                                   onclick="window.location.href='StudentControllerServlet'"
                                   class="cancel"/>
                        </td>
                    </tr>
                </table>
            </form>

            <p>
                <a href="StudentControllerServlet">Back to List</a>
            </p>
        </div>
    </div>
</body>
</html>
