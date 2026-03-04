<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="conn.Conn" %>
<%@ page import="java.sql.*" %>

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

<div class="container-fluid mt-4">
  
  <h3 class="text-center mb-4 text-btn btn-primary">All Students</h3>

  <table class="table table-bordered table-striped table-hover text-center w-300">
    <thead class="table-dark">
      <tr>
        <th>Id</th>
        <th>Name</th>
        <th>Email</th>
        <th>Phone</th>
        <th>Course</th>
        <th>City</th>
        <th>Password</th>
        <th>Fees</th>
        <th>Branch</th>
        <th>Amount</th>
        <th>State</th>
        <th>Address</th>
        <th>Action</th>
      </tr>
    </thead>

    <tbody>
      <%
        try {
          Connection dbs = Conn.getCon();
          String q = "select * from student";
          PreparedStatement ps = dbs.prepareStatement(q);
          ResultSet rs = ps.executeQuery();

          while (rs.next()) {
      %>
      <tr>
        <td><%= rs.getString("id") %></td>
        <td><%= rs.getString("user") %></td>
        <td><%= rs.getString("email") %></td>
        <td><%= rs.getString("phone") %></td>
        <td><%= rs.getString("course") %></td>
        <td><%= rs.getString("city") %></td>
        <td><%= rs.getString("pass") %></td>
        <td><%= rs.getString("fees") %></td>
        <td><%= rs.getString("branch") %></td>
        <td><%= rs.getString("amount") %></td>
        <td><%= rs.getString("state") %></td>
        <td><%= rs.getString("address") %></td>
        <td>
          <a href="edit.jsp?id=<%= rs.getString("id") %>" class="btn btn-sm btn-success">Edit</a>
          <a href="delete.jsp?id=<%= rs.getString("id") %>" class="btn btn-sm btn-danger">Delete</a>
        </td>
      </tr>
      <%
          }
        } catch (Exception e) {
          e.printStackTrace();
        }
      %>
    </tbody>
  </table>

</div>

</body>
</html>
