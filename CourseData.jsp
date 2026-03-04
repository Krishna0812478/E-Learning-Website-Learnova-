<%@ page import="java.sql.*" %>
<%@ page import="conn.Conn" %>
<%@ page contentType="text/html; charset=ISO-8859-1" language="java" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Learnova</title>
  <link rel="icon" href="https://s3-alpha.figma.com/hub/file/2234220057298753800/resized/1200x720/a0318f58-0601-47fc-9211-97359507b42d-cover.png" width="100%" height="100%">
<%@ include file="AdminNav.jsp" %>
<link rel="stylesheet" href="css/bootstrap.css">
</head>

<body>

<div class="container-fluid mt-4">
  <h2 class="text-center mb-4 text-btn btn-primary">All Courses</h2>

  <%
    String course = request.getParameter("course");
    String duration = request.getParameter("duration");
    String fee = request.getParameter("fee");
    String project = request.getParameter("project");
    String trainer = request.getParameter("name");
    String start = request.getParameter("start");
    String end = request.getParameter("end");
    String description = request.getParameter("description");

    try {
      Connection dbs = Conn.getCon();

      if (course != null && duration != null && fee != null) {
        String q = "INSERT INTO registration (course, duration, fee, project, name, start, end, description) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        PreparedStatement ps = dbs.prepareStatement(q);
        ps.setString(1, course);
        ps.setString(2, duration);
        ps.setString(3, fee);
        ps.setString(4, project);
        ps.setString(5, trainer);
        ps.setString(6, start);
        ps.setString(7, end);
        ps.setString(8, description);
        ps.executeUpdate();
        ps.close();
      }

      String query = "SELECT * FROM registration";
      PreparedStatement ps2 = dbs.prepareStatement(query);
      ResultSet rs = ps2.executeQuery();
  %>

  <table class="table table-bordered table-striped table-hover text-center w-100">
    <thead class="table-dark">
      <tr>
        <th>ID</th>
        <th>Course</th>
        <th>Duration</th>
        <th>Fee</th>
        <th>Project</th>
        <th>Trainer</th>
        <th>Start</th>
        <th>End</th>
        <th>Description</th>
        <th>Actions</th>
      </tr>
    </thead>

    <tbody>
      <%
        while (rs.next()) {
      %>
      <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("course") %></td>
        <td><%= rs.getString("duration") %></td>
        <td><%= rs.getString("fee") %></td>
        <td><%= rs.getString("project") %></td>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getString("start") %></td>
        <td><%= rs.getString("end") %></td>
        <td><%= rs.getString("description") %></td>
        <td>
          <a href="editregistration.jsp?id=<%= rs.getInt("id") %>" class="btn btn-sm btn-success">Edit</a>
          <a href="deleteregistration.jsp?id=<%= rs.getInt("id") %>" class="btn btn-sm btn-danger">Delete</a>
        </td>
      </tr>
      <%
        }
      %>
    </tbody>
  </table>

  <%
    } catch (Exception e) {
      out.println("<p class='text-danger'>Error: " + e.getMessage() + "</p>");
    }
  %>

</div>

</body>
</html>
