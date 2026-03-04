<!DOCTYPE html>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="conn.Conn"%>
<%@page import="java.sql.Connection"%>
<html lang="en">

<head>
   <title>Learnova</title>
  <link rel="icon" href="https://s3-alpha.figma.com/hub/file/2234220057298753800/resized/1200x720/a0318f58-0601-47fc-9211-97359507b42d-cover.png" width="100%" height="100%">
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>
  <link href="https://fonts.googleapis.com/css?family=Muli:300,400,700,900" rel="stylesheet">
  <link rel="stylesheet" href="fonts/icomoon/style.css">

  <link rel="stylesheet" href="css/bootstrap.min.css">
  <link rel="stylesheet" href="css/jquery-ui.css">
  <link rel="stylesheet" href="css/owl.carousel.min.css">
  <link rel="stylesheet" href="css/owl.theme.dexfault.min.css">
  <link rel="stylesheet" href="css/owl.theme.default.min.css">

  <link rel="stylesheet" href="css/jquery.fancybox.min.css">

  <link rel="stylesheet" href="css/bootstrap-datepicker.css">

  <link rel="stylesheet" href="fonts/flaticon/font/flaticon.css">

  <link rel="stylesheet" href="css/aos.css">
  <link href="css/jquery.mb.YTPlayer.min.css" media="all" rel="stylesheet" type="text/css">

  <link rel="stylesheet" href="css/style.css">


</head>
<body>
<%@include file="nav.jsp" %>
<br><br><br><br>

     <div class="container">
  <div class="row">

<%
    try {
        Connection dbs = Conn.getCon();
        Statement st = dbs.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM trainer");

        while (rs.next()) {
%>

<div class="col-md-4 mb-4">
  <div class="card h-100">
    <img src="<%=rs.getString("filename") %>" 
         class="card-img-top" 
         style="height: 200px; object-fit: cover;" 
         alt="...">

    <div class="card-body">
      <h5 class="card-title">Name: <%=rs.getString("name") %></h5>
      <p class="card-text">Skills: <%=rs.getString("skill") %></p>
      <p class="card-text">Experience: <%=rs.getString("exp") %> years</p>
      <p class="card-text">Phone No.: <%=rs.getString("phone") %></p>
    </div>
  </div>
</div>

<%
        }
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

  </div>
</div>

 
</body>

</html>