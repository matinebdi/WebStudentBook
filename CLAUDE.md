# CLAUDE.md

## Project Overview
WebStudentBook is a Java MVC web app (Servlet + JSP) with CRUD operations on a student database using Oracle XE.

## Build
- Maven project: `mvn clean package`
- Maven location (no global install): `"C:\Program Files\JetBrains\IntelliJ IDEA 2025.2.4\plugins\maven\lib\maven3\bin\mvn"`
- Java: OpenJDK 25 at `C:\Users\matin\.jdks\openjdk-25`
- Requires `JAVA_HOME` set before running Maven from CLI

## Run
- Tomcat 11 at `C:\Users\matin\Documents\apache-tomcat-11.0.15-windows-x64\apache-tomcat-11.0.15`
- Run from IntelliJ with Tomcat run configuration (war exploded, context `/WebStudentBook`)
- App URL: http://localhost:8080/WebStudentBook/

## Database
- Oracle XE on Docker, port 1521
- User: SYS as SYSDBA, password: admin
- JDBC URL: `jdbc:oracle:thin:@localhost:1521:XE`
- JNDI resource name: `jdbc/student_tracker`
- Table creation script: `sql/create-tables.sql`

## Architecture
- Package: `com.matin.web.jdbc`
- Model: `Student.java` (JavaBean)
- DAO: `StudentDbUtil.java` (all DB operations)
- Servlets: one per action (Add, Edit, Delete, List, Test)
- Views: JSP with JSTL (`list-students.jsp`, `add-student.jsp`, `edit-student.jsp`)
- Config: `web.xml` (deployment descriptor), `context.xml` (JNDI DataSource)
