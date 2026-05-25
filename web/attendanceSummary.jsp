<%@ page import="java.sql.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Today's Attendance Summary</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
     <%@ include file="navbar.jsp" %>
<div class="container mt-5">
   
    <h2 class="text-center mb-4">Today's Attendance Summary</h2>

    <!-- Buttons -->
    <form method="post" class="text-center mb-4">
        <button type="submit" name="action" value="present" class="btn btn-success me-3">Show Present Students Today</button>
        <button type="submit" name="action" value="absent" class="btn btn-danger">Show Absent Students Today</button>
    </form>

    <%
        String action = request.getParameter("action");
        if (action != null) {
            String statusFilter = action.equals("present") ? "Present" : "Absent";
    %>

    <!-- Dynamic Header -->
    <h4 class="text-center text-<%= action.equals("present") ? "success" : "danger" %>">
        Students Marked <%= statusFilter.toUpperCase() %> Today
    </h4>

    <%
        Connection con = null;
        PreparedStatement pst = null;
        ResultSet rs = null;
        int totalCount = 0;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ummhat", "root", "123456");

            // Count Query
            String countQuery = "SELECT COUNT(*) AS total FROM attendance WHERE status = ? AND date = CURDATE()";
            pst = con.prepareStatement(countQuery);
            pst.setString(1, statusFilter);
            rs = pst.executeQuery();
            if (rs.next()) {
                totalCount = rs.getInt("total");
            }
            rs.close();
            pst.close();
    %>

    <!-- Total Display -->
    <div class="alert alert-info text-center">
        Total <strong><%= statusFilter %></strong> Students Today: <strong><%= totalCount %></strong>
    </div>

    <!-- Data Table -->
    <table class="table table-bordered table-striped mt-3">
        <thead class="table-dark">
            <tr>
                <th>Student Name</th>
                <th>Class</th>
                <th>Phone No</th>
            </tr>
        </thead>
        <tbody>
        <%
            // Get student details
            String dataQuery = "SELECT s.name, s.class, s.phoneno FROM attendance a " +
                               "JOIN students s ON a.student_id = s.student_id " +
                               "WHERE a.status = ? AND a.date = CURDATE()";
            pst = con.prepareStatement(dataQuery);
            pst.setString(1, statusFilter);
            rs = pst.executeQuery();

            boolean found = false;
            while (rs.next()) {
                found = true;
        %>
            <tr>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("class") %></td>
                <td><%= rs.getString("phoneno") %></td>
            </tr>
        <%
            }
            if (!found) {
        %>
            <tr><td colspan="3" class="text-center">No records found.</td></tr>
        <%
            }
        } catch (Exception e) {
            out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
        } finally {
            if (rs != null) rs.close();
            if (pst != null) pst.close();
            if (con != null) con.close();
        }
    %>
        </tbody>
    </table>
    <% } %>
</div>
</body>
</html>
