<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Management Home</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        html, body {
            height: 100%;
            scroll-behavior: smooth;
            overflow-y: scroll;
        }

        body::-webkit-scrollbar {
            width: 10px;
        }

        body::-webkit-scrollbar-thumb {
            background-color: #ffffff;
            border-radius: 10px;
        }

        body::-webkit-scrollbar-track {
            background-color: #f1f1f1;
        }

        .card:hover {
            transform: scale(1.03);
            transition: transform 0.3s ease-in-out;
        }

        .section-padding {
            padding: 50px 0;
        }

        footer {
            background-color: #343a40;
            color: white;
            padding: 20px 0;
            text-align: center;
            margin-top: 50px;
        }

        .icon-wrapper {
            font-size: 3rem;
            color: #0d6efd;
        }
    </style>
</head>
<body>

<%@ include file="navbar.jsp" %>

<!-- Carousel Slider -->
<div id="homeSlider" class="carousel slide" data-bs-ride="carousel">
    <div class="carousel-inner">
        <div class="carousel-item active">
            <img src="images/one.jpg" class="d-block w-100" alt="Slide 1" height="400">
        </div>
        <div class="carousel-item">
            <img src="images/two.jpg" class="d-block w-100" alt="Slide 2" height="400">
        </div>
        <div class="carousel-item">
            <img src="images/three.jpg" class="d-block w-100" alt="Slide 3" height="400">
        </div>
    </div>
    <button class="carousel-control-prev" type="button" data-bs-target="#homeSlider" data-bs-slide="prev">
        <span class="carousel-control-prev-icon"></span>
    </button>
    <button class="carousel-control-next" type="button" data-bs-target="#homeSlider" data-bs-slide="next">
        <span class="carousel-control-next-icon"></span>
    </button>
</div>

<!-- Main Content -->
<div class="container section-padding">
    <h2 class="text-center mb-5">Welcome to Student Attendance Management System</h2>
    <div class="row g-4">

        <div class="col-md-6 col-lg-3">
            <a href="registration.jsp" class="text-decoration-none text-dark">
                <div class="card border-0 shadow text-center">
                    <div class="py-4">
                        <i class="bi bi-person-plus-fill icon-wrapper"></i>
                    </div>
                    <div class="card-body">
                        <h5 class="card-title">Register Student</h5>
                        <p class="card-text">Add new student details.</p>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-6 col-lg-3">
            <a href="ViewAllStudentInfo.jsp" class="text-decoration-none text-dark">
                <div class="card border-0 shadow text-center">
                    <div class="py-4">
                        <i class="bi bi-people-fill icon-wrapper"></i>
                    </div>
                    <div class="card-body">
                        <h5 class="card-title">View Students</h5>
                        <p class="card-text">See all registered students.</p>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-6 col-lg-3">
            <a href="attendence.jsp" class="text-decoration-none text-dark">
                <div class="card border-0 shadow text-center">
                    <div class="py-4">
                        <i class="bi bi-check-square-fill icon-wrapper"></i>
                    </div>
                    <div class="card-body">
                        <h5 class="card-title">Take Attendance</h5>
                        <p class="card-text">Mark student attendance daily.</p>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-6 col-lg-3">
            <a href="frequentlyAbsentdate.jsp" class="text-decoration-none text-dark">
                <div class="card border-0 shadow text-center">
                    <div class="py-4">
                        <i class="bi bi-calendar-x-fill icon-wrapper"></i>
                    </div>
                    <div class="card-body">
                        <h5 class="card-title">Absent on Specific Date</h5>
                        <p class="card-text">Track students absent on a specific date.</p>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-6 col-lg-3">
            <a href="frequentlyAbsent.jsp" class="text-decoration-none text-dark">
                <div class="card border-0 shadow text-center">
                    <div class="py-4">
                        <i class="bi bi-exclamation-triangle-fill icon-wrapper"></i>
                    </div>
                    <div class="card-body">
                        <h5 class="card-title">Frequent Absentees</h5>
                        <p class="card-text">Track students with frequent absences.</p>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-6 col-lg-3">
            <a href="attendanceSummary.jsp" class="text-decoration-none text-dark">
                <div class="card border-0 shadow text-center">
                    <div class="py-4">
                        <i class="bi bi-bar-chart-fill icon-wrapper"></i>
                    </div>
                    <div class="card-body">
                        <h5 class="card-title">Total Present and Absent Students</h5>
                        <p class="card-text">View today's present and absent student list.</p>
                    </div>
                </div>
            </a>
        </div>

    </div>
</div>

<!-- Footer -->
<%@ include file="footer.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
