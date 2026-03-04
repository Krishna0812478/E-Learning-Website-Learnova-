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
String user=request.getParameter("user");
String email=request.getParameter("email");
String phone=request.getParameter("phone");
String branch=request.getParameter("branch");
String amount=request.getParameter("amount");
String state=request.getParameter("state");
String city=request.getParameter("city");
String category=request.getParameter("category");
String address=request.getParameter("address");
int i=0;

try{
	Connection dbs=Conn.getCon();
	String q="insert into registers(user,email,phone,branch,amount,state,city,category,address) values(?,?,?,?,?,?,?,?,?)";
	PreparedStatement ps=dbs.prepareStatement(q);
	ps.setString(1, user);
    ps.setString(2, email);
    ps.setString(3, phone);
    ps.setString(4, branch);
    ps.setString(5, amount);
    ps.setString(6, state);
    ps.setString(7, city);
    ps.setString(8, category);
    ps.setString(9, address);

    i = ps.executeUpdate();
    if (i>0) 
    {
        response.sendRedirect("onlineregistration.jsp?msg=valid");
    } 
} 
catch (Exception e) 
{
    e.printStackTrace();
}




%>

</body>
</html>