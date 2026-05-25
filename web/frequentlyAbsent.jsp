<%@ page import="java.sql.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Frequently Absent Students</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
     <%@ include file="navbar.jsp" %>
<div class="container mt-5">
    <h2 class="mb-4 text-center">Frequently Absent Students</h2>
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
                Connection con = null;
                PreparedStatement pst = null;
                ResultSet rs = null;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ummhat", "root", "123456");

                    String query = "SELECT s.name, s.class, s.phoneno, COUNT(a.status) as absent_count " +
                                   "FROM attendance a " +
                                   "JOIN students s ON a.student_id = s.student_id " +
                                   "WHERE a.status = 'Absent' " +
                                   "GROUP BY s.student_id " +
                                   "ORDER BY absent_count DESC";

                    pst = con.prepareStatement(query);
                    rs = pst.executeQuery();

                    while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("class") %></td>
                <td><%= rs.getString("phoneno") %></td>
                <td><%= rs.getInt("absent_count") %></td>
            </tr>
            <%
                    }
                } catch (Exception e) {
                    out.println("<tr><td colspan='4'>Error: " + e.getMessage() + "</td></tr>");
                }
            %>
        </tbody>
    </table>
</div>
</body>
</html>
