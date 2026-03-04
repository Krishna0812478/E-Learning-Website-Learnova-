<%@ page import="conn.Conn" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>

<head>
<meta charset="ISO-8859-1">
<title>Learnova</title>
  <link rel="icon" href="https://s3-alpha.figma.com/hub/file/2234220057298753800/resized/1200x720/a0318f58-0601-47fc-9211-97359507b42d-cover.png" width="100%" height="100%"><%@ include file="AdminNav.jsp" %>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
</head>

<body>
<%
String id = request.getParameter("id");

if (id != null && !id.isEmpty()) {
    try {
        Connection dbs = Conn.getCon();
        String q = "SELECT * FROM registration WHERE id = ?";
        PreparedStatement ps = dbs.prepareStatement(q);
        ps.setString(1, id);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
%>
<div class="container">
  <h2 class="text-center mt-4">Add Course for Student</h2>
  <form action="updatecourse.jsp" method="post">

    <div class="row">
      <div class="mb-3 col-6">
        <label class="form-label" for="id">Student ID</label>
        <input type="text" name="id" id="id" class="form-control" readonly value="<%=rs.getString("id")%>">
      </div>

      <div class="mb-3 col-6">
        <label class="form-label" for="course">Course Title</label>
        <select class="form-select" name="course" id="course" required>
          <option value="" disabled>Select your Course</option>
          <option value="javafullstack" <%= "javafullstack".equals(rs.getString("course")) ? "selected" : "" %>>Java FullStack</option>
          <option value="javaexpert" <%= "javaexpert".equals(rs.getString("course")) ? "selected" : "" %>>Java Expert</option>
          <option value="c++" <%= "c++".equals(rs.getString("course")) ? "selected" : "" %>>C++</option>
          <option value="asp.net" <%= "asp.net".equals(rs.getString("course")) ? "selected" : "" %>>ASP.NET</option>
          <option value="mean" <%= "mean".equals(rs.getString("course")) ? "selected" : "" %>>Mean Stack</option>
          <option value="mern" <%= "mern".equals(rs.getString("course")) ? "selected" : "" %>>Mern Stack</option>
        </select>
      </div>
    </div>

    <div class="row">
      <div class="mb-3 col-6">
        <label class="form-label" for="duration">Duration</label>
        <select class="form-select" name="duration" id="duration" required>
          <option value="" disabled selected>Select Duration</option>
        <option value="2 months">2 Months</option>
        <option value="4 months">4 Months</option>
        <option value="6 Months">6 Months</option>
         <option value="8 Months">8 Months</option>
        <option value="10 Months">10 Months</option>
        <option value="12 Months">12 Months</option>
        </select>
      </div>

      <div class="mb-3 col-6">
        <label class="form-label" for="fee">Fees</label>
        <input type="text" name="fee" id="fee" class="form-control" >
      </div>
    </div>

    <div class="row">
      <div class="mb-3 col-6">
        <label class="form-label" for="project">Project</label>
        <select class="form-select" name="project" id="project" required>
          <option value="" disabled>Select Project</option>
          
        <option value="minor">Minor Project</option>
        <option value="major">Major Project</option>
        <option value="medium">Medium Project</option>
        </select>
      </div>

      <div class="mb-3 col-6">
        <label class="form-label" for="name">Trainer Name</label>
        <input type="text" name="name" id="name" class="form-control" >
      </div>
    </div>

    <div class="row">
      <div class="mb-3 col-6">
        <label class="form-label">Start Date</label>
        <input type="date" name="start" class="form-control" >
      </div>

      <div class="mb-3 col-6">
        <label class="form-label">End Date</label>
        <input type="date" name="end" class="form-control" >
      </div>
    </div>

    <div class="mb-3">
      <label class="form-label" for="description">Description</label>
      <textarea name="description" id="description" class="form-control" rows="4"></textarea>
    </div>

    <div class="mb-3 text-center">
      <button type="submit" class="btn btn-lg btn-success">Update Course</button>
       <a type="button" class="btn btn-lg btn-success" href="getallregistration.jsp">Back</a>
    </div>

  </form>
</div>

<%
        }
        
    } catch (Exception e) {
        out.println("<p class='text-danger'>Error: " + e.getMessage() + "</p>");
    }
} else {
    out.println("<p class='text-danger text-center mt-5'>No student ID provided.</p>");
}
%>
</body>
</html>
