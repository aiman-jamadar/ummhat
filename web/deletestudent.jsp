<%@ page import="java.sql.*" %>
<%
    int studentId = Integer.parseInt(request.getParameter("id"));
    Connection con = null;
    PreparedStatement pst = null;
    String message = "";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ummhat", "root", "123456");

        // Step 1: Delete attendance records
        pst = con.prepareStatement("DELETE FROM attendance WHERE student_id = ?");
        pst.setInt(1, studentId);
        pst.executeUpdate();
        pst.close();

        // Step 2: Delete student
        pst = con.prepareStatement("DELETE FROM students WHERE student_id = ?");
        pst.setInt(1, studentId);
        int rows = pst.executeUpdate();

        if (rows > 0) {
            message = "Student and their attendance records deleted successfully.";
        } else {
            message = "Student not found or already deleted.";
        }

    } catch (Exception e) {
        message = "Error: " + e.getMessage();
    } finally {
        if (pst != null) pst.close();
        if (con != null) con.close();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Delete Student</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <div class="alert alert-info text-center">
        <%= message %>
    </div>
    <div class="text-center">
        <a href="ViewAllStudentInfo.jsp" class="btn btn-primary">Back to Student List</a>
    </div>
</div>
</body>
</html>
