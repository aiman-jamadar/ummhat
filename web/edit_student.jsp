<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="javax.servlet.http.Part" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    Connection con = null;
    PreparedStatement pst = null;
    ResultSet rs = null;
    String name = "", phoneno = "", address = "", className = "", photo = "";
    Date admissionDate = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ummhat", "root", "123456");
        pst = con.prepareStatement("SELECT * FROM students WHERE student_id = ?");
        pst.setInt(1, id);
        rs = pst.executeQuery();
        if (rs.next()) {
            name = rs.getString("name");
            phoneno = rs.getString("phoneno");
            address = rs.getString("address");
            className = rs.getString("class");
            admissionDate = rs.getDate("admission_date");
            photo = rs.getString("photo");
        }
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        if (rs != null) rs.close();
        if (pst != null) pst.close();
        if (con != null) con.close();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Student</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
     <%@ include file="navbar.jsp" %>
<div class="container mt-5">
    <h2 class="text-center mb-4">Edit Student Information</h2>

    <form action="UpdateStudentServlet" method="post" enctype="multipart/form-data" class="border p-4 rounded bg-light shadow">
        <input type="hidden" name="id" value="<%= id %>">

        <div class="mb-3">
            <label class="form-label">Name:</label>
            <input type="text" name="name" class="form-control" value="<%= name %>" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Phone No:</label>
            <input type="text" name="phoneno" class="form-control" value="<%= phoneno %>" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Address:</label>
            <input type="text" name="address" class="form-control" value="<%= address %>" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Class:</label>
            <input type="text" name="class" class="form-control" value="<%= className %>" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Admission Date:</label>
            <input type="date" name="admission_date" class="form-control" value="<%= admissionDate %>" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Current Photo:</label><br>
            <img src="images/<%= photo %>" width="120" class="rounded mb-2">
            <input type="file" name="photo" class="form-control mt-2">
            <input type="hidden" name="existing_photo" value="<%= photo %>">
        </div>

        <div class="text-center">
            <button type="submit" class="btn btn-primary">Update Student</button>
            <a href="ViewAllStudents.jsp" class="btn btn-secondary">Cancel</a>
        </div>
    </form>
</div>
</body>
</html>
