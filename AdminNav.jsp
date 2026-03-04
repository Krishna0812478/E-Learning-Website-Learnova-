<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Learnova</title>
  <link rel="icon" href="https://s3-alpha.figma.com/hub/file/2234220057298753800/resized/1200x720/a0318f58-0601-47fc-9211-97359507b42d-cover.png" width="100%" height="100%">

<!-- Bootstrap CSS -->
<link rel="stylesheet" href="../css/bootstrap.min.css">

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"
        crossorigin="anonymous"></script>
        <style>
.custom-navbar {
    background-color: #4988C4;
}
</style>
        
</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark custom-navbar">
  <div class="container-fluid">
    
    <!-- Brand -->
    <a class="navbar-brand" href="AdminHome.jsp"><b>Admin Home</b></a>

    <!-- Toggle button -->
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
            data-bs-target="#navbarSupportedContent">
      <span class="navbar-toggler-icon"></span>
    </button>

    <!-- Navbar content -->
    <div class="collapse navbar-collapse" id="navbarSupportedContent">
      <ul class="navbar-nav">

        <li class="nav-item">
          <a class="nav-link" href="getallregistration.jsp"><b>All Registrations</b></a>
        </li>

		<li class="nav-item">
          <a class="nav-link" href="teacher.jsp"><b>Trainer's Data</b></a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="View-Trainers.jsp"><b>View Trainer</b></a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="viewContact.jsp"><b>Contact Query</b></a>
        </li>
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
            <b>View Data</b>
          </a>
          <ul class="dropdown-menu">
            <li><a class="dropdown-item" href="addStudent.jsp">Admission Form</a></li>
            <li><hr class="dropdown-divider"></li>
            <li><a class="dropdown-item" href="alldata.jsp">Student Data</a></li>
            <li><hr class="dropdown-divider"></li>
            <li><a class="dropdown-item" href="addcourse.jsp">Add Courses</a></li>
            <li><hr class="dropdown-divider"></li>
            <li><a class="dropdown-item" href="CourseData.jsp">Course Data</a></li>
            
         
            
          </ul>
        </li>

      </ul>

      <!-- Logout Button (Styled) -->
      <form action="Logout.jsp" method="post" style="margin-left:auto">
        <button class="btn btn-danger" >Logout</button>
      </form>
    </div>
  </div>
</nav>

</body>
</html>
