<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>All Students</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        img.student-photo {
            width: 100px;
            height: 100px;
            object-fit: cover;
            border-radius: 10px;
            border: 2px solid #dee2e6;
        }

        .btn-edit {
            background-color: #ffc107;
            color: white;
        }

        .btn-delete {
            background-color: #dc3545;
            color: white;
        }
    </style>
</head>
<body>
    <%@ include file="navbar.jsp" %>
<div class="container mt-5">
    <h2 class="text-center mb-4">🎓 All Registered Students</h2>

    <table class="table table-bordered table-hover text-center">
        <thead class="table-dark">
            <tr>
                <th>Photo</th>
                <th>Name</th>
                <th>Phone No</th>
                <th>Address</th>
                <th>Class</th>
                <th>Admission Date</th>
                <th>Actions</th>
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
                String sql = "SELECT * FROM students";
                pst = con.prepareStatement(sql);
                rs = pst.executeQuery();

                while (rs.next()) {
        %>
            <tr>
                <td>
                    <img src="images/<%= rs.getString("photo") %>" class="student-photo" alt="Student Photo">
                </td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("phoneno") %></td>
                <td><%= rs.getString("address") %></td>
                <td><%= rs.getString("class") %></td>
                <td><%= rs.getDate("admission_date") %></td>
                <td>
                    <a href="edit_student.jsp?id=<%= rs.getInt("student_id") %>" class="btn btn-sm btn-edit me-2">Edit</a>
                    <a href="deletestudent.jsp?id=<%= rs.getInt("student_id") %>" class="btn btn-sm btn-delete" onclick="return confirm('Are you sure you want to delete this student?');">Delete</a>
                </td>
            </tr>
        <%
                }
            } catch (Exception e) {
                out.println("<tr><td colspan='7'>Error: " + e.getMessage() + "</td></tr>");
            } finally {
                if (rs != null) rs.close();
                if (pst != null) pst.close();
                if (con != null) con.close();
            }
        %>
        </tbody>
    </table>
</div>
        
</body>
</html>
