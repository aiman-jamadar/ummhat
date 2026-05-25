<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Mark Attendance</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
     <%@ include file="navbar.jsp" %>
<div class="container mt-5">
    <h2 class="text-center mb-4">Mark Student Attendance</h2>
    <form method="post">
        <table class="table table-bordered">
            <thead class="table-dark">
                <tr>
                    <th>Student ID</th>
                    <th>Name</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <%
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ummhat", "root", "123456");
                        Statement stmt = con.createStatement();
                        ResultSet rs = stmt.executeQuery("SELECT student_id, name FROM students");

                        while (rs.next()) {
                            int id = rs.getInt("student_id");
                            String name = rs.getString("name");
                %>
                <tr>
                    <td><%= id %><input type="hidden" name="student_ids" value="<%= id %>"></td>
                    <td><%= name %></td>
                    <td>
                        <select name="status_<%= id %>" class="form-select" required>
                            <option value="Present">Present</option>
                            <option value="Absent">Absent</option>
                        </select>
                    </td>
                </tr>
                <%
                        }
                    } catch (Exception e) {
                        out.println("<tr><td colspan='3'>Error: " + e.getMessage() + "</td></tr>");
                    }
                %>
            </tbody>
        </table>
        <div class="text-center">
            <button type="submit" class="btn btn-success">Submit Attendance</button>
        </div>
    </form>

    <%-- Process Attendance Submission --%>
    <%
        if (request.getMethod().equalsIgnoreCase("POST")) {
            String[] studentIds = request.getParameterValues("student_ids");

            try {
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ummhat", "root", "123456");
                PreparedStatement pst = con.prepareStatement("INSERT INTO attendance (student_id, date, status) VALUES (?, CURRENT_DATE(), ?)");

                for (String sid : studentIds) {
                    String status = request.getParameter("status_" + sid);
                    pst.setInt(1, Integer.parseInt(sid));
                    pst.setString(2, status);
                    pst.addBatch();
                }

                pst.executeBatch();
                out.println("<div class='alert alert-success mt-3'>Attendance submitted successfully!</div>");

            } catch (Exception e) {
                out.println("<div class='alert alert-danger mt-3'>Error: " + e.getMessage() + "</div>");
            }
        }
    %>
</div>
</body>
</html>
