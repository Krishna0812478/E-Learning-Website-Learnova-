<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="conn.Conn" %>
    <%@ page import="java.sql.*" %>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Learnova</title>
  <link rel="icon" href="https://s3-alpha.figma.com/hub/file/2234220057298753800/resized/1200x720/a0318f58-0601-47fc-9211-97359507b42d-cover.png" width="100%" height="100%"><link rel="stylesheet" type="text/css" href="../css/bootstrap.css">
</head>
<body>
<%
String id=request.getParameter("id");

try{
	   Connection dbs=Conn.getCon();
	   String q="select * from student where id=?";
	   PreparedStatement ps=dbs.prepareStatement(q);
	   ps.setString(1,id);
	   ResultSet rs=ps.executeQuery();	   
	   while(rs.next())
	   {
		   %>
		   
  <div class="container">
  <h2 class="text-center text-btn btn-success mt-4">Update Details</h2>
  <form action="studentupdate.jsp" method="post">
	   
	   <div class="row">
    <div class="mb-3 col-6 mt-4">
      <label class="form-label" for="id">User Id</label>
      <input type="text" name="id" placeholder="Enter userid..." id="id" required 
      class="form-control" readonly="readonly" value="<%=rs.getString("id")%>">
    </div>
    
    
    <div class="mb-3 col-6 mt-4">
      <label class="form-label" for="user">UserName</label>
      <input type="text" name="user" placeholder="Enter username..." id="user" required 
      class="form-control" value="<%=rs.getString("user")%>">
    </div>
     </div>
 
 <div class="row">
    <div class="mb-3 col-6 ">
      <label class="form-label" for="email">Email</label>
      <input type="email" name="email" placeholder="Enter email..." id="email" required 
      class="form-control" value="<%=rs.getString("email")%>">
    </div>
    
     
    <div class="mb-3 col-6">
      <label class="form-label" for="phone">Phone</label>
      <input type="text" name="phone" placeholder="Enter Phone..." id="phone" required 
      class="form-control" value="<%=rs.getString("phone")%>">
    </div>
      </div>
    
    <div class="row">
    <div class="mb-3 col-6">
      <label class="form-label" for="course">Course</label>
      <select class="form-control" name="course" placeholder="Enter course..." id="course" required value="<%=rs.getString("course")%>">
        <option value="" disabled selected>Select your Course</option>
        <option value="javafullstack">Java FullStack</option>
        <option value="javaexpert">Java Expert</option>
        <option value="c++">C++</option>
         <option value="asp.net">ASP.NET</option>
        <option value="mean">Mean Stack</option>
        <option value="mern">Mern Stack</option>
      </select>
    </div>
  
    
    
    <div class="mb-3 col-6">
      <label class="form-label" for="city">City</label>
      <input type="text" name="city" placeholder="Enter city" id="city" required 
      class="form-control" value="<%=rs.getString("city")%>">
    </div>
       </div>
       
       <div class="row">
    <div class="mb-3 col-6">
      <label class="form-label" for="pass">Password</label>
      <input type="password" name="pass" placeholder="Enter password..." id="pass" required 
      class="form-control" value="<%=rs.getString("pass")%>">  
   </div>  
    
    
    <div class="mb-3 col-6">
      <label class="form-label" for="amount">Amount</label>
      <input type="amount" name="amount" placeholder="Enter Amount..." id="amount" required 
      class="form-control" value="<%=rs.getString("amount")%>">
    </div>
 </div>
 
 <div class="row">
    <div class="mb-3 col-6">
      <label class="form-label" for="fees">Fees</label>
      <input type="text" name="fees" placeholder="Enter Fees..." id="fees" required 
      class="form-control" value="<%=rs.getString("fees")%>">  
   </div>  
    
    
    <div class="mb-3 col-6">
      <label class="form-label" for="branch">Branch</label>
      <input type="text" name="branch" placeholder="Enter Branch..." id="branch" required 
      class="form-control" value="<%=rs.getString("branch")%>">
    </div>
 </div>

<div class="row">
<div class="mb-3">
    <div class="mb-3 col-6">
      <label class="form-label" for="state">State</label>
      <select class="form-select"  name="state" placeholder="Enter State..." id="state" required value="<%=rs.getString("state")%>">
        <option value="" disabled selected>Select your state</option>
        <option value="mp">Madhya Pradesh</option>
        <option value="up">Uttar Pradesh</option>
        <option value="haryana">Haryana</option>
        <option value="delhi">Delhi</option>
        <option value="rajasthan">Rajasthan</option>
      </select>
   
   </div>
    
    
      <label class="form-label" for="address">Address</label>
      <textarea rows="4" cols="6" name="address" placeholder="Enter Address..." id="address" class="form-control" ></textarea>
    </div>
    </div>

    <div class="mb-3 text-center">
      <button type="submit" class="btn btn-lg btn-success">Update</button>
      <a type="button" class="btn btn-lg btn-success" href="alldata.jsp">Back</a>
    </div>
  </form>
</div>
	   
   <%
	   }
}
catch(Exception e)
{
	   e.printStackTrace();
}
   %>

</body>
</html>