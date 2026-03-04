<!DOCTYPE html>
<html lang="en">

<head>
  <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Learnova</title>
  <link rel="icon" href="https://s3-alpha.figma.com/hub/file/2234220057298753800/resized/1200x720/a0318f58-0601-47fc-9211-97359507b42d-cover.png" width="100%" height="100%">
<link href="https://fonts.googleapis.com/css?family=Muli:300,400,700,900" rel="stylesheet">
  <link rel="stylesheet" href="fonts/icomoon/style.css">
<script type="text/javascript" src="js/bootstrap.js"></script>

  <link rel="stylesheet" href="css/bootstrap.min.css">
  <link rel="stylesheet" href="css/jquery-ui.css">
  <link rel="stylesheet" href="css/owl.carousel.min.css">
  <link rel="stylesheet" href="css/owl.theme.default.min.css">
  <link rel="stylesheet" href="css/owl.theme.default.min.css">

  <link rel="stylesheet" href="css/jquery.fancybox.min.css">

  <link rel="stylesheet" href="css/bootstrap-datepicker.css">

  <link rel="stylesheet" href="fonts/flaticon/font/flaticon.css">

  <link rel="stylesheet" href="css/aos.css">
  <link href="css/jquery.mb.YTPlayer.min.css" media="all" rel="stylesheet" type="text/css">

  <link rel="stylesheet" href="css/style.css">
<%@include file="nav.jsp" %>
</head>
<body>
    
    

    <div class="custom-breadcrumns border-bottom">
      <div class="container">
        <a href="index.html">Home</a>
        <span class="mx-3 icon-keyboard_arrow_right"></span>
        <span class="current">Contact</span>
      </div>
    </div>

    <div class="site-section">
    <div class="container">
        <form action="./contactsave.jsp" method="post">

        <%
        String msg = request.getParameter("msg");
        if("success".equals(msg)){
        %>
            <div class="alert alert-success text-center">
                Message Sent Successfully!
            </div>
        <%
        }
        else if("error".equals(msg)){
        %>
            <div class="alert alert-danger text-center">
                Something went wrong!
            </div>
        <%
        }
        %>

        <div class="row d-flex align-items-stretch">

            <!-- First Column -->
            <div class="col-6 d-flex">
                <div class="card  border-3 rounded-4 w-100 h-90">
                    
                    <div class="card-header bg-primary text-white text-center py-3">
                        <h4 class="mb-0">Get In Touch</h4>
                    </div>

                    <div class="card-body d-flex flex-column justify-content-center">
                        <div class="mb-3">
                            <h5 class="text-center">For further details, including questions and partnership opportunities, please email to: <b>info@Learnova.com</b> or use our contact form.
                            </h5>
                        </div>
                        <div class="mb-3">
                            <h5 class="text-primary"><b>Location:</b></h5>
                            <p>Noida Sector 16</p>
                        </div>

                        <div class="mb-3">
                            <h5 class="text-primary"><b>Phone:</b></h5>
                            <p>7070905090</p>
                        </div>

                        <div class="mb-3">
                          <h5 class="text-primary"><b> WhatsApp:</b></h5>
                            <p>9999993213</p>
                        </div>

                        <div class="mb-3">
                            <h5 class="text-primary"><b>Email:</b></h5>
                            <p>info@ELearnova.com</p>
                        </div>

                        <div>
                            <h5 class="text-primary"><b>Address:</b></h5>
                            <p>
                                A-43 & A-52, Noida Sector 16, Behind MacD,<br>
                                201301, UP (Near Sector 16 Metro Station Exit Gate No. 4)
                            </p>
                        </div>

                    </div>
                </div>
            </div>

            <!-- Second Column -->
            <div class="col-6">

                <div class="form-group mb-3">
                    <label>First Name</label>
                    <input type="text" name="fname" class="form-control form-control-lg" placeholder="Enter First Name...">
                </div>

                <div class="form-group mb-3">
                    <label>Last Name</label>
                    <input type="text" name="lname" class="form-control form-control-lg" placeholder="Enter Last Name...">
                </div>

                <div class="form-group mb-3">
                    <label>Email ID</label>
                    <input type="email" name="email" class="form-control form-control-lg" placeholder="Enter Email...">
                </div>

                <div class="form-group mb-3">
                    <label>Phone No.</label>
                    <input type="text" name="phone" class="form-control form-control-lg" placeholder="Enter Phone No...">
                </div>

                <div class="form-group mb-3">
                    <label>Message</label>
                    <textarea name="message" rows="5" class="form-control" placeholder="Enter Your Message Here..."></textarea>
                </div>

                <div class="mb-3">
                    <input type="submit" value="Send Message" class="btn btn-primary btn-lg w-100">
                </div>

            </div>

        </div>
        </form>
    </div>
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

    

 
  <!-- .site-wrap -->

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