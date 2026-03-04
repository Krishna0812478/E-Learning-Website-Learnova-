<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="conn.Conn" %>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Learnova</title>
  <link rel="icon" href="https://s3-alpha.figma.com/hub/file/2234220057298753800/resized/1200x720/a0318f58-0601-47fc-9211-97359507b42d-cover.png" width="100%" height="100%"><%@ include file="AdminNav.jsp" %>
</head>
<body>
<%
String id=request.getParameter("id");

int i=0;

try{
	Connection dbs=Conn.getCon();
	String q="delete from registration where id=?";
	PreparedStatement ps=dbs.prepareStatement(q);
	ps.setString(1, id);
    

    i = ps.executeUpdate();

} 
catch (Exception e) 
{
    out.println("<center><h3 style='color:red;'>Error: " + e.getMessage() + "</h3></center>");
    e.printStackTrace();
}

if (i>0) 
{
    response.sendRedirect("getallregistration.jsp");
} 
else 
{
    out.print("<center><h2>Registration failed. Please try again.</h2></center>");
    RequestDispatcher rd = request.getRequestDispatcher("getallregistration.jsp");
    rd.include(request, response);
}


%>
</body>
</html>