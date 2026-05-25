<%@ page import="java.sql.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Register Student</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background-color: #f4f7fa;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    .form-wrapper {
      max-width: 700px;
      margin: 60px auto;
      padding: 40px;
      background-color: #ffffff;
      border-radius: 16px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
      transition: all 0.3s ease;
    }

    .form-wrapper:hover {
      box-shadow: 0 12px 28px rgba(0, 0, 0, 0.12);
    }

    .form-title {
      text-align: center;
      margin-bottom: 30px;
      color: #00796b;
    }

    .form-label {
      font-weight: 500;
    }

    .btn-primary {
      background-color: #00796b;
      border: none;
    }

    .btn-primary:hover {
      background-color: #004d40;
    }
  </style>
</head>
<body>

<%@ include file="navbar.jsp" %>

<div class="container">
  <div class="form-wrapper">
    <h2 class="form-title">Register Student</h2>

    <form action="registration" method="post" enctype="multipart/form-data">
      <div class="mb-3">
        <label for="name" class="form-label">Name:</label>
        <input type="text" id="name" name="name" class="form-control" placeholder="Enter student name" required>
      </div>

      <div class="mb-3">
        <label for="phoneno" class="form-label">Phone No:</label>
        <input type="number" id="phoneno" name="phoneno" class="form-control" placeholder="Enter phone number" required>
      </div>

      <div class="mb-3">
        <label for="address" class="form-label">Address:</label>
        <textarea id="address" name="address" class="form-control" rows="2" placeholder="Enter address" required></textarea>
      </div>

      <div class="mb-3">
        <label for="photo" class="form-label">Photo:</label>
        <input type="file" id="photo" name="photo" class="form-control" required>
      </div>

      <div class="mb-3">
        <label for="class" class="form-label">Class:</label>
        <input type="text" id="class" name="class" class="form-control" placeholder="Enter class" required>
      </div>

      <div class="mb-3">
        <label for="admission_date" class="form-label">Admission Date:</label>
        <input type="date" id="admission_date" name="admission_date" class="form-control" required>
      </div>

      <div class="text-center">
        <button type="submit" class="btn btn-primary px-4">Submit</button>
      </div>
    </form>
  </div>
</div>



<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
