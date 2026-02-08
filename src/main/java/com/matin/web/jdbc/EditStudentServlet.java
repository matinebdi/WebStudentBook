package com.matin.web.jdbc;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import javax.naming.Context;
import javax.naming.InitialContext;
import javax.sql.DataSource;
import java.io.IOException;

@WebServlet("/EditStudentServlet")
public class EditStudentServlet extends HttpServlet {

    private StudentDbUtil studentDbUtil;

    @Override
    public void init() throws ServletException {
        try {
            Context initContext = new InitialContext();
            Context envContext = (Context) initContext.lookup("java:comp/env");
            DataSource dataSource = (DataSource) envContext.lookup("jdbc/student_tracker");
            studentDbUtil = new StudentDbUtil(dataSource);
        } catch (Exception e) {
            throw new ServletException("Could not initialize StudentDbUtil", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int studentId = Integer.parseInt(request.getParameter("studentId"));

        try {
            Student student = studentDbUtil.fetchStudent(studentId);
            request.setAttribute("THE_STUDENT", student);
            RequestDispatcher dispatcher = request.getRequestDispatcher("/edit-student.jsp");
            dispatcher.forward(request, response);
        } catch (Exception e) {
            throw new ServletException("Error fetching student for edit", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("studentId"));
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");

        Student student = new Student(id, firstName, lastName, email);

        try {
            studentDbUtil.updateStudent(student);
        } catch (Exception e) {
            throw new ServletException("Error updating student", e);
        }

        response.sendRedirect(request.getContextPath() + "/StudentControllerServlet");
    }
}
