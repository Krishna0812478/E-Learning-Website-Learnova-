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
  <h2 class="text-center text-btn btn-primary">Addmission Form</h2>

  <form action="addData.jsp" method="post">

    <div class="row">
      <div class="col-md-6 mb-3">
        <label>UserName</label>
        <input type="text" name="user" class="form-control" placeholder="Enter username" required>
      </div>

      <div class="col-md-6 mb-3">
        <label>Email</label>
        <input type="email" name="email" class="form-control" placeholder="Enter email" required>
      </div>
    </div>

    <div class="row">
      <div class="col-md-6 mb-3">
        <label>Phone</label>
        <input type="text" name="phone" class="form-control" placeholder="Enter phone number" required>
      </div>

      <div class="col-md-6 mb-3">
        <label>Course</label>
        <select name="course" class="form-control" required>
          <option value="">Select your course</option>
          <option>Java FullStack</option>
          <option>Java Expert</option>
          <option>C++</option>
          <option>ASP.NET</option>
          <option>MEAN Stack</option>
          <option>MERN Stack</option>
           <option>Python</option>
            <option>Machine Learning</option>
             <option>DSA</option>
        </select>
      </div>
    </div>

    <div class="row">
      <div class="col-md-6 mb-3">
        <label>City</label>
        <input type="text" name="city" class="form-control" placeholder="Enter city" required>
      </div>

      <div class="col-md-6 mb-3">
        <label>Password</label>
        <input type="password" name="pass" class="form-control" placeholder="Enter password" required>
      </div>
    </div>
    <div class="row">
      <div class="col-md-6 mb-3">
        <label>Fees</label>
        <input type="text" name="fees" class="form-control" placeholder="Total Fees..." required>
      </div>

      <div class="col-md-6 mb-3">
        <label>Branch</label>
        <select name="branch" class="form-control" required>
          <option value="">Select your Branch</option>
          <option>CSE</option>
          <option>IT</option>
          <option>Data Science</option>
        </select>
      </div>
    </div>

    <div class="row">
      <div class="col-md-6 mb-3">
        <label>Amount</label>
        <input type="text" name="amount" class="form-control" placeholder="Enter amount" required>
      </div>

      <div class="col-md-6 mb-3">
        <label>State</label>
        <select name="state" class="form-control" required>
          <option value="">Select your state</option>
          <option>Madhya Pradesh</option>
          <option>Uttar Pradesh</option>
          <option>Haryana</option>
          <option>Delhi</option>
          <option>Rajasthan</option>
          <option>Uttrakhand</option>
        </select>
      </div>
    </div>

    <div class="mb-3">
      <label>Address</label>
      <textarea name="address" rows="3" class="form-control" placeholder="Enter full address"></textarea>
    </div>

    <div class="text-center">
      <button type="submit" class="btn btn-primary btn-lg">Submit</button>
    </div>

  </form>
</div>

</body>
</html>
