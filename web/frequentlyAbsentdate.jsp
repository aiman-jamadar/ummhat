<%@ page import="java.sql.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Frequently Absent Students (With Date)</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
     <%@ include file="navbar.jsp" %>
<div class="container mt-5">
    <h2 class="text-center mb-4">Frequently Absent Students</h2>

    <!-- Date Filter Form -->
    <form method="post" class="row g-3 mb-4">
        <div class="col-md-5">
            <label for="from" class="form-label">From Date:</label>
            <input type="date" id="from" name="from_date" class="form-control" required>
        </div>
        <div class="col-md-5">
            <label for="to" class="form-label">To Date:</label>
            <input type="date" id="to" name="to_date" class="form-control" required>
        </div>
        <div class="col-md-2 align-self-end">
            <button type="submit" class="btn btn-primary w-100">Filter</button>
        </div>
    </form>

    <table class="table table-bordered table-striped">
        <thead class="table-dark">
            <tr>
                <th>Student Name</th>
                <th>Class</th>
                <th>Phone No</th>
                <th>Absent Count</th>
            </tr>
        </thead>
        <tbody>
        <%
            String fromDate = request.getParameter("from_date");
            String toDate = request.getParameter("to_date");

            if (fromDate != null && toDate != null) {
                Connection con = null;
                PreparedStatement pst = null;
                ResultSet rs = null;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ummhat", "root", "123456");

                    String query = "SELECT s.name, s.class, s.phoneno, COUNT(a.status) AS absent_count " +
                                   "FROM attendance a " +
                                   "JOIN students s ON a.student_id = s.student_id " +
                                   "WHERE a.status = 'Absent' AND a.date BETWEEN ? AND ? " +
                                   "GROUP BY s.student_id " +
                                   "ORDER BY absent_count DESC";

                    pst = con.prepareStatement(query);
                    pst.setString(1, fromDate);
                    pst.setString(2, toDate);
                    rs = pst.executeQuery();

                    boolean found = false;
                    while (rs.next()) {
                        found = true;
        %>
            <tr>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("class") %></td>
                <td><%= rs.getString("phoneno") %></td>
                <td><%= rs.getInt("absent_count") %></td>
            </tr>
        <%
                    }
                    if (!found) {
                        out.println("<tr><td colspan='4' class='text-center'>No absentees found for selected dates.</td></tr>");
                    }
                } catch (Exception e) {
                    out.println("<tr><td colspan='4'>Error: " + e.getMessage() + "</td></tr>");
                }
            }
        %>
        </tbody>
    </table>
</div>
</body>
</html>
