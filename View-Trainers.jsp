<!DOCTYPE html>
<html>
<%@page import="conn.Conn"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<head>
    <meta charset="UTF-8">
    <title>Learnova</title>
  <link rel="icon" href="https://s3-alpha.figma.com/hub/file/2234220057298753800/resized/1200x720/a0318f58-0601-47fc-9211-97359507b42d-cover.png" width="100%" height="100%">
    <link rel="stylesheet" type="text/css" href="../css/bootstrap.css"> 
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
</head>
<body>

    <h2 class="text-center text-btn btn-success">Trainer Details</h2>
    <%
        try {
            Connection dbs = Conn.getCon();
            Statement st = dbs.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM trainer");
    %>
    <br>
    <table class="table table-bordered table-hover">
        <tr>
            <th>Name</th>
            <th>Skills</th>
            <th>Experience</th>
            <th>Phone</th>
            <th>City</th>
             <th>Image</th>
             <th>Action</th>
             
        </tr>
        <%
            while (rs.next()) {
            	 String name = rs.getString("name");
            	 String skill = rs.getString("skill");
            	 String exp = rs.getString("exp");
            	 String phone = rs.getString("phone");
            	 String city = rs.getString("city");
                String filename = rs.getString("filename");
                String path = rs.getString("path");
        %>
        <tr>
        <td><%=name %></td>
        <td><%=skill %></td>
        <td><%=exp %></td>
        <td><%=phone %></td>
        <td><%=city %></td>
            <td><img src="<%=request.getContextPath() + "/" + filename%>" width="50%" height="200"/></td>
<td>
  <a href="deletedetails.jsp?id=<%=rs.getInt("id")%>" 
     class="btn btn-danger btn-sm">
     Delete
  </a>
</td>
        </tr>
        <% } %>
    </table>
    <%
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    %>
    <center> <td><a href='teacher.jsp' type="button" class="btn btn-success btn-lg px-5">Back</a></center>
</body>
</html>
