# WebStudentBook

A Java MVC web application (Servlet + JSP) that performs CRUD operations on a student database.

## Tech Stack

- **Java 17** with Jakarta EE (Servlet 6.0, JSP 3.1, JSTL 3.0)
- **Apache Tomcat 11**
- **Oracle Database XE** (Docker)
- **Maven** for build management

## Project Structure

```
src/main/
├── java/com/matin/web/jdbc/
│   ├── Student.java                  # JavaBean model
│   ├── StudentDbUtil.java            # DAO (CRUD operations)
│   ├── StudentControllerServlet.java # Main controller - lists students
│   ├── AddStudentServlet.java        # Add student flow
│   ├── EditStudentServlet.java       # Edit student flow
│   ├── DeleteStudentServlet.java     # Delete student
│   └── TestServlet.java             # DB connection test
└── webapp/
    ├── META-INF/context.xml          # JNDI DataSource config
    ├── WEB-INF/web.xml               # Deployment descriptor
    ├── index.jsp                     # Redirect to main page
    ├── list-students.jsp             # Student list table
    ├── add-student.jsp               # Add student form
    ├── edit-student.jsp              # Edit student form
    └── css/
        ├── style.css                 # Main page styling
        └── add-student-style.css     # Form styling
```

## Database Setup

1. Start Oracle XE on Docker:
   ```
   docker run -d -p 1521:1521 -e ORACLE_PASSWORD=admin container-registry.oracle.com/database/express:latest
   ```

2. Run the table creation script (`sql/create-tables.sql`) in your database console.

## Build & Deploy

1. Build the WAR:
   ```
   mvn clean package
   ```

2. Deploy `target/WebStudentBook.war` to Tomcat 11, or run from IntelliJ with a Tomcat run configuration.

3. Open: http://localhost:8080/WebStudentBook/

## Configuration

Database connection is configured in `src/main/webapp/META-INF/context.xml`:
- **JDBC URL**: `jdbc:oracle:thin:@localhost:1521:XE`
- **User**: `SYS` (as SYSDBA)
- **Password**: `admin`
