<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="java.sql.*"%>
<%@page import="conn.Conn"%>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Learnova</title>
  <link rel="icon" href="https://s3-alpha.figma.com/hub/file/2234220057298753800/resized/1200x720/a0318f58-0601-47fc-9211-97359507b42d-cover.png" width="100%" height="100%">
</head>
<body>
<%@include file="AdminNav.jsp" %>


<%
Connection con = Conn.getCon();
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM contacts");
%>

<table class="table table-bordered">
<tr>
    <th>First Name</th>
    <th>Last Name</th>
    <th>Email</th>
    <th>Phone</th>
    <th>Message</th>
    <th>Action</th>
</tr>

<%
while(rs.next()){
%>
<tr>
    <td><%=rs.getString("fname")%></td>
    <td><%=rs.getString("lname")%></td>
    <td><%=rs.getString("email")%></td>
    <td><%=rs.getString("phone")%></td>
    <td><%=rs.getString("message")%></td>
    <td>
  <a href="deletecontact.jsp?id=<%=rs.getInt("id")%>" 
     class="btn btn-danger btn-sm">
     Delete
  </a>
</td>
</tr>
<%
}
%>
</table>

</body>
</html>