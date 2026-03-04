<%@ page import="conn.Conn" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Learnova</title>
  <link rel="icon" href="https://s3-alpha.figma.com/hub/file/2234220057298753800/resized/1200x720/a0318f58-0601-47fc-9211-97359507b42d-cover.png" width="100%" height="100%"><link rel="stylesheet" href="css/bootstrap.css">
</head>
<body class="bg-light text-center mt-5">

<%
String id = request.getParameter("id");
String course = request.getParameter("course");
String duration = request.getParameter("duration");
String fee = request.getParameter("fee");
String project = request.getParameter("project");
String name = request.getParameter("name");
String start = request.getParameter("start");
String end = request.getParameter("end");
String description = request.getParameter("description");

try {
    Connection con = Conn.getCon();
    String q = "UPDATE registration SET course=?, duration=?, fee=?, project=?, name=?, start=?, end=?, description=? WHERE id=?";
    PreparedStatement ps = con.prepareStatement(q);
    
    ps.setString(1, course);
    ps.setString(2, duration);
    ps.setString(3, fee);
    ps.setString(4, project);
    ps.setString(5, name);
    ps.setString(6, start);
    ps.setString(7, end);
    ps.setString(8, description);
    ps.setString(9, id);
    
    int result = ps.executeUpdate();
    
    if(result > 0) {
    	response.sendRedirect("getallregistration.jsp");
    } else {
        out.println("<h3 class='text-danger'>Update failed. Please try again.</h3>");
    }

    

} catch(Exception e) {
    out.println("<p class='text-danger'>Error: " + e.getMessage() + "</p>");
}
%>

</body>
</html>
