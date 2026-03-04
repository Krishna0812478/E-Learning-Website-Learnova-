<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="java.sql.*"%>
<%@page import="conn.Conn"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Learnova</title>
  <link rel="icon" href="https://s3-alpha.figma.com/hub/file/2234220057298753800/resized/1200x720/a0318f58-0601-47fc-9211-97359507b42d-cover.png" width="100%" height="100%"></head>
<body>


<%
String fname = request.getParameter("fname");
String lname = request.getParameter("lname");
String email = request.getParameter("email");
String phone = request.getParameter("phone");
String message = request.getParameter("message");

try {
    Connection con = Conn.getCon();
    PreparedStatement ps = con.prepareStatement(
        "INSERT INTO contacts(fname,lname,email,phone,message) VALUES(?,?,?,?,?)"
    );

    ps.setString(1, fname);
    ps.setString(2, lname);
    ps.setString(3, email);
    ps.setString(4, phone);
    ps.setString(5, message);

    ps.executeUpdate();

    response.sendRedirect("contact.jsp?msg=success");
} catch(Exception e) {
    out.println("Error: " + e.getMessage());
}
%>


</body>
</html>