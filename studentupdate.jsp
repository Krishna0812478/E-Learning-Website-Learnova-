<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="conn.Conn" %>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Learnova</title>
  <link rel="icon" href="https://s3-alpha.figma.com/hub/file/2234220057298753800/resized/1200x720/a0318f58-0601-47fc-9211-97359507b42d-cover.png" width="100%" height="100%"></head>
<body>
<%
String id=request.getParameter("id");
String user=request.getParameter("user");
String email=request.getParameter("email");
String phone=request.getParameter("phone");
String course=request.getParameter("course");
String city=request.getParameter("city");
String pass=request.getParameter("pass");
String fees=request.getParameter("fees");
String branch=request.getParameter("branch");
String amount=request.getParameter("amount");
String state=request.getParameter("state");
String address=request.getParameter("address");
int i=0;

try{
	Connection dbs=Conn.getCon();
	String q="update student set user=?,email=?,phone=?,course=?,city=?,pass=?,fees=?,branch=?,amount=?,state=?,address=? where id=? ";
	PreparedStatement ps=dbs.prepareStatement(q);
	ps.setString(1, user);
    ps.setString(2, email);
    ps.setString(3, phone);
    ps.setString(4, course);
    ps.setString(5, city);
    ps.setString(6, pass);
    ps.setString(7, fees);
    ps.setString(8, branch);
    ps.setString(9, amount);
    ps.setString(10, state);
    ps.setString(11, address);
    ps.setString(12, id);

    i = ps.executeUpdate();

} 
catch (Exception e) 
{
    out.println("<center><h3 style='color:red;'>Error: " + e.getMessage() + "</h3></center>");
    e.printStackTrace();
}

if (i>0) 
{
    response.sendRedirect("alldata.jsp");
} 
else 
{
    out.print("<center><h2>Registration failed. Please try again.</h2></center>");
    RequestDispatcher rd = request.getRequestDispatcher("edit.jsp");
    rd.include(request, response);
}


%>
</body>
</html>