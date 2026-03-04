<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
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
  <h2 class="text-center text-btn btn-primary">Trainer's Data</h2>

  <form action="../FileUploadServlet" method="post" enctype="multipart/form-data">

    <div class="row">
      <div class="col-md-6 mb-3">
        <label>Trainer Name</label>
        <input type="text" name="name" class="form-control" placeholder="Enter name..." required>
      </div>

      <div class="col-md-6 mb-3">
        <label>Technical Skills</label>
        <input type="text" name="skill" class="form-control" placeholder="Enter skills..." required>
      </div>
    </div>

    <div class="row">
      <div class="col-md-6 mb-3">
        <label>Phone</label>
        <input type="text" name="phone" class="form-control" placeholder="Enter phone number" required>
      </div>

      <div class="col-md-6 mb-3">
        <label>Experience</label>
        <input type="text" name="exp" class="form-control" placeholder="Enter Experience..." required>
      </div>
    </div>

    <div class="row">
      <div class="col-md-6 mb-3">
        <label>City</label>
        <input type="text" name="city" class="form-control" placeholder="Enter city" required>
      </div>

      <div class="col-md-6 mb-3">
        <label>Upload Image</label>
        <input type="file" name="file" class="form-control" required>
      </div>


 </div>
    <div class="mb-3">
      <label>Address</label>
      <textarea name="address" rows="3" class="form-control" placeholder="Enter full address"></textarea>
    </div>
 
  
  
    <div class="text-center">
      <button type="submit" class="btn btn-primary">Submit</button>
    </div>

  </form>
</div>

</body>
</html>
