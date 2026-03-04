<!DOCTYPE html>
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
<br><br><br>
<div class="container py-5">
<%
String msg = request.getParameter("msg");
if("valid".equals(msg))
{
	%>
<h2> We will call you shortly....Thank You</h2>
<% 
}
%>


  
  <h2 class="text-center mb-4 text-btn btn-primary">Registration Form</h2>

  <form action="actionreg.jsp" method="post">

    <div class="row">
      <div class="col-md-6 mb-3">
        <label>UserName</label>
        <input type="text" name="user" class="form-control" placeholder="Enter username" required>
      </div>

      <div class="col-md-6 mb-3">
        <label>Email</label>
        <input type="email" name="email" class="form-control" placeholder="Enter email" required>
      </div>
    </div>

    <div class="row">
      <div class="col-md-6 mb-3">
        <label>Phone</label>
        <input type="text" name="phone" class="form-control" placeholder="Enter phone number" required>
      </div>

      <div class="col-md-6 mb-3">
        <label>Branch</label>
        <select name="branch" class="form-control" required>
          <option value="">Select your Branch</option>
          <option>CSE</option>
          <option>IT</option>
          <option>Data Science</option>
        </select>
      </div>
    </div>

    <div class="row">
      <div class="col-md-6 mb-3">
        <label>Amount</label>
        <input type="text" name="amount" class="form-control" placeholder="Enter amount" required>
      </div>

      <div class="col-md-6 mb-3">
        <label>State</label>
        <select name="state" class="form-control" required>
          <option value="">Select your state</option>
          <option>Madhya Pradesh</option>
          <option>Uttar Pradesh</option>
          <option>Haryana</option>
          <option>Delhi</option>
          <option>Rajasthan</option>
          <option>Uttrakhand</option>
        </select>
      </div>
    </div>

    <div class="row">
      <div class="col-md-6 mb-3">
        <label>City</label>
        <input type="text" name="city" class="form-control" placeholder="Enter city" required>
      </div>

      <div class="col-md-6 mb-3">
        <label>Category</label>
        <select name="category" class="form-control" required>
          <option value="">Select category</option>
          <option>General</option>
          <option>OBC</option>
          <option>SC</option>
          <option>ST</option>
        </select>
      </div>
    </div>

    <div class="mb-3">
      <label>Address</label>
      <textarea name="address" rows="3" class="form-control" placeholder="Enter full address"></textarea>
    </div>

    <div class="text-center">
      <button type="submit" class="btn btn-primary">Submit</button>
    </div>

  </form>
</div>
<div class="footer" >
  <div class="container">
    <div class="row">
      <div class="col-lg-3">
     <h3 class="footer-heading"><span>Our Services</span></h3>
<ul class="list-unstyled">
  <li><a href="#">Corporate Training</a></li>
  <li><a href="#">Online Training</a></li>
  <li><a href="#">Classroom Training</a></li>
  <li><a href="#">Interview Preparation</a></li>
  <li><a href="#">Resume Building</a></li>
</ul>

        
      </div>

      <div class="col-lg-3">
        <h3 class="footer-heading"><span>About Institute</span></h3>
<ul class="list-unstyled">
  <li><a href="about.jsp">About Us</a></li>
  <li><a href="about.jsp">Our Mission</a></li>
  <li><a href="about.jsp">Our Vision</a></li>
  <li><a href="about.jsp">Why Choose Us</a></li>
  <li><a href="about.jsp">Success Stories</a></li>
</ul>

      </div>

      <div class="col-lg-3">
        <h3 class="footer-heading"><span>Our Courses</span></h3>
        <ul class="list-unstyled">
          <li><a href="javafullstack.jsp">Java FullStack</a></li>
          <li><a href="c++.jsp">C++</a></li>
          <li><a href="python.jsp">Python</a></li>
          <li><a href="ml.jsp">Machine Learning</a></li>
          <li><a href="javaexpert.jsp">Java Expert</a></li>
          <li><a href="dsa.jsp">DSA</a></li>
        </ul>
      </div>

      <div class="col-lg-3">
        <h3 class="footer-heading"><span>Contact</span></h3>
        <ul class="list-unstyled">
          <li><a href="contact.jsp">Help Center</a></li>
          <li><a href="contact.jsp">Support Community</a></li>
          <li><a href="contact.jsp">Press</a></li>
          <li><a href="contact.jsp">Share Your Story</a></li>
          <li><a href="contact.jsp">Our Supporters</a></li>
        </ul>
      </div>
    </div>

    <div class="row">
      <div class="col-12">
        <div class="copyright text-center">
          <p>
            Learnova &copy;
            <script>document.write(new Date().getFullYear());</script>
            All rights reserved
          </p>
        </div>
      </div>
    </div>
  </div>
</div>


  






  <!-- loader -->
  <div id="loader" class="show fullscreen"><svg class="circular" width="48px" height="48px"><circle class="path-bg" cx="24" cy="24" r="22" fill="none" stroke-width="4" stroke="#eeeeee"/><circle class="path" cx="24" cy="24" r="22" fill="none" stroke-width="4" stroke-miterlimit="10" stroke="#51be78"/></svg></div>

  <script src="js/jquery-3.3.1.min.js"></script>
  <script src="js/jquery-migrate-3.0.1.min.js"></script>
  <script src="js/jquery-ui.js"></script>
  <script src="js/popper.min.js"></script>
  <script src="js/bootstrap.min.js"></script>
  <script src="js/owl.carousel.min.js"></script>
  <script src="js/jquery.stellar.min.js"></script>
  <script src="js/jquery.countdown.min.js"></script>
  <script src="js/bootstrap-datepicker.min.js"></script>
  <script src="js/jquery.easing.1.3.js"></script>
  <script src="js/aos.js"></script>
  <script src="js/jquery.fancybox.min.js"></script>
  <script src="js/jquery.sticky.js"></script>
  <script src="js/jquery.mb.YTPlayer.min.js"></script>




  <script src="js/main.js"></script>

</body>

</html>