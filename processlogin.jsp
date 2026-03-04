<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="conn.Conn" %>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Learnova</title>
  <link rel="icon" href="https://s3-alpha.figma.com/hub/file/2234220057298753800/resized/1200x720/a0318f58-0601-47fc-9211-97359507b42d-cover.png" width="100%" height="100%"><script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>

<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
</head>
<body>
<%
String email = request.getParameter("email");
String pass = request.getParameter("pass");

try {
    if ("admin@gmail.com".equals(email) && "0812".equals(pass)) 
    {
    	session=request.getSession();
    	session.setAttribute("email",email);
    	response.sendRedirect("Admin/AdminHome.jsp");
        
    } 
    else 
    {   
    	try
    	{
    		Connection dbs=Conn.getCon();
    		String q="select * from register where email=? and pass=?";
    		PreparedStatement ps= dbs.prepareStatement(q);
    		
    	    ps.setString(1, email);    	    
    	    ps.setString(2, pass);
    	    
    	    ResultSet rs = ps.executeQuery();
    	    if(rs.next())
    	    {
    	    	session=request.getSession();
    	    	session.setAttribute("email",email);
    	    	response.sendRedirect("user/UserDashboard.jsp");
    	    }
    	    else
    	    {
    	    	out.print("error");
    	    	RequestDispatcher rd = request.getRequestDispatcher("session.jsp");
    	        rd.include(request, response);
    	    }
    	    	

    	} 
    	catch (Exception e) 
    	{
    	    out.println("<center><h3 style='color:red;'>Error: " + e.getMessage() + "</h3></center>");
    	    e.printStackTrace();
    	}

    	}
    	
    }

catch (Exception e) {
   
    e.printStackTrace(); // For debugging (shows in server console)
}

%>

</body>
</html>