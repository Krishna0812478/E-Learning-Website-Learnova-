<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Learnova</title>
  <link rel="icon" href="https://s3-alpha.figma.com/hub/file/2234220057298753800/resized/1200x720/a0318f58-0601-47fc-9211-97359507b42d-cover.png" width="100%" height="100%">
<%@include file="AdminNav.jsp" %>
<link rel="stylesheet" href="css/bootstrap.css">
</head>

<body>

<div class="container mt-4">
  
  <!-- Heading with spacing -->
  <h2 class="text-center mb-4 text-btn btn-primary">Add Courses</h2>

  <form action="CourseData.jsp" method="post">

    <div class="row mb-3">
      <div class="col-md-6">
        <label class="form-label">Course Title</label>
        <select name="course" class="form-control" required>
          <option value="">Select Course</option>
          <option>Java FullStack</option>
          <option>Java Expert</option>
          <option>C++</option>
          <option>ASP.NET</option>
          <option>MEAN Stack</option>
          <option>MERN Stack</option>
          <option>Python</option>
          <option>DSA</option>
          <option>Machine Learning</option>
        </select>
      </div>

      <div class="col-md-6">
        <label class="form-label">Duration</label>
        <select name="duration" class="form-control" required>
          <option value="">Select Duration</option>
          <option>2 Months</option>
          <option>4 Months</option>
          <option>6 Months</option>
          <option>8 Months</option>
        </select>
      </div>
    </div>

    <div class="row mb-3">
      <div class="col-md-6">
        <label class="form-label">Fees</label>
        <input type="text" name="fee" class="form-control" placeholder="Enter fees" required>
      </div>

      <div class="col-md-6">
        <label class="form-label">Project</label>
        <select name="project" class="form-control" required>
          <option value="">Select Project</option>
          <option>Minor Project</option>
          <option>Medium Project</option>
          <option>Major Project</option>
        </select>
      </div>
    </div>

    <div class="row mb-3">
      <div class="col-md-6">
        <label class="form-label">Trainer Name</label>
        <input type="text" name="name" class="form-control" placeholder="Enter trainer name" required>
      </div>

      <div class="col-md-6">
        <label class="form-label">Start Date</label>
        <input type="date" name="start" class="form-control">
      </div>
    </div>

    <div class="row mb-3">
      <div class="col-md-6">
        <label class="form-label">End Date</label>
        <input type="date" name="end" class="form-control">
      </div>
    </div>

    <div class="mb-4">
      <label class="form-label">Description</label>
      <textarea name="description" rows="3" class="form-control" placeholder="Enter course description"></textarea>
    </div>

    <div class="text-center">
      <button type="submit" class="btn btn-primary">Add Course</button>
    </div>

  </form>
</div>

</body>
</html>
