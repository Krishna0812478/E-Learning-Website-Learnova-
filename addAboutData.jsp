<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Learnova</title>
  <link rel="icon" href="https://s3-alpha.figma.com/hub/file/2234220057298753800/resized/1200x720/a0318f58-0601-47fc-9211-97359507b42d-cover.png" width="100%" height="100%"><link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
<%@include file="AdminNav.jsp" %>
</head>
<body>
<div class="container">
<form action="aboutdata.jsp" method="post">
  <div class="mb-3">
    <label for="about" class="form-label">About Us</label>
    <textarea rows="3" cols="3" id="about" placeholder="Enter description..." name="about"
    class="form-control"></textarea>
  </div>

  <a href="index.jsp" class="btn btn-sm text-btn btn-primary">Submit</a>
  <a href="deleteabout.jsp" class="btn btn-sm btn-danger">Delete</a>
</form>
</div>
</body>
</html>