
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.sms.model.Student" %>

<%
    List<Student> students =
        (List<Student>) request.getAttribute("students");

    int totalStudents = students != null ? students.size() : 0;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Management System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="dashboard">

    <aside class="sidebar">

        <div class="logo">STUDENT<span>HUB.</span></div>

        <h4>MAIN MENU</h4>

        <a href="students" class="nav-link active">Dashboard</a>
        <a href="students" class="nav-link">Students</a>
        <a href="#" class="nav-link">Add Student</a>

        <h4>MANAGEMENT</h4>

        <a href="#" class="nav-link">Departments</a>
        <a href="#" class="nav-link">Courses</a>
        <a href="#" class="nav-link">Settings</a>

    </aside>

    <main class="main-content">

        <header class="topbar">

            <div>
                <h1>Dashboard Overview</h1>
                <p>Welcome back, Admin! Here's what's happening today.</p>
            </div>

            <div class="admin">Admin Account</div>

        </header>

        <section class="stats">

            <div class="stat-card">
                <p>Total Students</p>
                <h2><%= totalStudents %></h2>
            </div>

            <div class="stat-card">
                <p>Total Departments</p>
                <h2>3</h2>
            </div>

            <div class="stat-card">
                <p>Active Courses</p>
                <h2>1</h2>
            </div>

        </section>

        <section class="content-card">

            <h2>Recent Students</h2>

            <input type="text" class="search-box"
                placeholder="Search students...">

            <div class="table-container">

                <table>

                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Department</th>
                            <th>Semester</th>
                        </tr>
                    </thead>

                    <tbody>

                    <% if (students != null && !students.isEmpty()) {
                        for (Student student : students) { %>

                        <tr>
                            <td><%= student.getId() %></td>
                            <td><%= student.getName() %></td>
                            <td><%= student.getEmail() %></td>
                            <td><%= student.getDepartment() %></td>
                            <td><%= student.getSemester() %></td>
                        </tr>

                    <%  }
                       } else { %>

                        <tr>
                            <td colspan="5">No students found.</td>
                        </tr>

                    <% } %>

                    </tbody>

                </table>

            </div>

        </section>

    </main>

</div>

</body>
</html>
