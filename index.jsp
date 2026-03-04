<!DOCTYPE html>
<html lang="en">
<%@ page import="java.sql.*" %>
<%@ page import="conn.*" %>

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
 <div class="container-fluid">
<div id="carouselExampleIndicators" class="carousel slide" data-bs-ride="carousel">
  <div class="carousel-indicators">
    <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
    <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="1" aria-label="Slide 2"></button>
    <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="2" aria-label="Slide 3"></button>
  </div>
  <div class="carousel-inner">
    <div class="carousel-item active">
      <img src="images/3.png" class="d-block w-100" alt="..." height="650px" width="100%">
    </div>
    <div class="carousel-item">
      <img src="images/img1.jpg" class="d-block w-100" alt="..." height="650px" width="100%"> 
    </div>
    <div class="carousel-item">
      <img src="images/img.jpg" class="d-block w-100" alt="..." height="650px" width="100%">
    </div>
  </div>
  
</div>
</div>


    <div class="site-section">
      <div class="container-fluid">
        <div class="row mb-5 justify-content-center text-center">
          <div class="col-lg-4 mb-5">
            <h2 class="section-title-underline mb-5">
              <span>Popular Courses</span>
            </h2>
          </div>
        </div>
       <div class="container">
    <div class="row justify-content-center">
        <%
        try {
            Connection dbs = Conn.getCon();
            String query = "SELECT * FROM registration limit 0,3";
            PreparedStatement ps = dbs.prepareStatement(query);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
        %>
                <div class="col-md-4 mb-2 d-flex justify-content-center">
                    <div class="card" style="width: 20rem; height: 300px; overflow:auto;">
                        <div class="card-body">
                            <h4 class="card-title text-center text-btn btn-primary"><%= rs.getString("course") %></h4>
                            <p class="card-text text-justify"><%= rs.getString("Description") %></p>
                            <p class="card-text"><%= rs.getString("Project") %></p>
                            <a href="#" class="btn btn-primary">Read More</a>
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
</div>
</div>

  
 
    <div class="site-section">
  <div class="container">

    <div class="row mb-5 justify-content-center text-center">
      <div class="col-lg-6 mb-5">
        <h2 class="section-title-underline mb-3">
          <span>Latest Courses</span>
        </h2>
        <p>Learnova</p>
      </div>
    </div>

    <div class="row">
    <%
        try {
            Connection dbs = Conn.getCon();
            String query = "SELECT course, project, fee, duration, SUBSTRING(description,1,175) AS short_value FROM registration";
            PreparedStatement ps = dbs.prepareStatement(query);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                String course = rs.getString("course");
                String project = rs.getString("project");
                String fee = rs.getString("fee");
                String duration = rs.getString("duration");
                String shortDescription = rs.getString("short_value");
    %>

        <div class="col-md-4">   <!-- ✅ Use column instead of margin-left -->
          <div class="card mb-4">
            <div class="card-body">
              <h4 class="card-title text-center text-btn btn-primary"><%= course %></h4>
              <p class="card-text"><%= shortDescription %>...</p>
              <p>Project: <%= project %></p>
              <p>Course Fee: <%= fee %></p>
              <p>Course Duration: <%= duration %></p>
            </div>
          </div>
        </div>

    <%
            }
            rs.close();
            ps.close();
            dbs.close();
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    %>
    </div>  <!-- ✅ row closed here -->

  </div>
</div>




    <div class="section-bg style-1" style="background-image: url('images/about_1.jpg');">
      <div class="container">
        <div class="row">
          <div class="col-lg-4">
            <h2 class="section-title-underline style-2">
              <span>About Our University</span>
            </h2>
          </div>
          <div class="col-lg-8">
            <p class="lead text-justify">**Learnova** is a well-known IT training institute in India that focuses on providing practical, industry-oriented education in the field of information technology. Established with the aim of bridging the gap between academic learning and real-world industry requirements, Learnove offers a wide range of courses in software development, networking, cloud computing, data science, cybersecurity, and digital marketing.
One of the key strengths of Learnove is its emphasis on hands-on training. Students work on live projects, case studies, and real-time scenarios, which helps them gain confidence and job-ready skills. The institute is supported by experienced trainers who have strong industry backgrounds and deep technical knowledge. This ensures that learners are exposed to the latest tools, technologies, and best practices used in the IT sector.
</p>
            <p><a href="about.jsp">Read more</a></p>
          </div>
        </div>
      </div>
    </div>

    <!-- // 05 - Block -->
  <div class="site-section">
      <div class="container">
        <div class="row mb-5">
          <div class="col-lg-4">
            <h2 class="section-title-underline">
              <span>Testimonials</span>
            </h2>
          </div>
        </div>


        <div class="owl-slide owl-carousel">

          <div class="ftco-testimonial-1">
            <div class="ftco-testimonial-vcard d-flex align-items-center mb-4">
              <img src="images/person_1.jpg" alt="Image" class="img-fluid mr-3">
              <div>
                <h3>Arpit Sharma</h3>
                <span>Java FullStack</span>
              </div>
            </div>
            <div>
              <p class="text-justify">"The Java training was well-organized and concept-focused. Core topics were explained clearly with real-time coding examples. It helped build strong programming fundamentals."</p>
            </div>
          </div>

          <div class="ftco-testimonial-1">
            <div class="ftco-testimonial-vcard d-flex align-items-center mb-4">
              <img src="images/person_2.jpg" alt="Image" class="img-fluid mr-3">
              <div>
                <h3>Kiran Joshi</h3>
                <span>Java Expert</span>
              </div>
            </div>
            <div>
              <p class="text-justify">"Advanced Java concepts were explained in depth with practical use cases. Sessions covered frameworks and industry-level practices. It greatly improved my confidence in enterprise Java development."</p>
            </div>
          </div>

          <div class="ftco-testimonial-1">
            <div class="ftco-testimonial-vcard d-flex align-items-center mb-4">
              <img src="images/person_4.jpg" alt="Image" class="img-fluid mr-3">
              <div>
                <h3>Pooja Singh</h3>
                <span>C++</span>
              </div>
            </div>
            <div>
              <p class="text-justify">"The C++ course strengthened my understanding of OOP, memory management, and performance-oriented coding. Practical exercises made learning effective and engaging."</p>
            </div>
          </div>

          <div class="ftco-testimonial-1">
            <div class="ftco-testimonial-vcard d-flex align-items-center mb-4">
              <img src="images/person_3.jpg" alt="Image" class="img-fluid mr-3">
              <div>
                <h3>Vikram Patel</h3>
                <span>Python</span>
              </div>
            </div>
            <div>
                <p class="text-justify">"Python classes were beginner-friendly and practical. Real-world examples made concepts easy to understand. It helped me apply Python in automation and data handling."</p>
            
            </div>
          </div>

          <div class="ftco-testimonial-1">
            <div class="ftco-testimonial-vcard d-flex align-items-center mb-4">
              <img src="images/person_2.jpg" alt="Image" class="img-fluid mr-3">
              <div>
                <h3>Meera Bhatia</h3>
                <span>DSA</span>
              </div>
            </div>
            <div>
              <p class="text-justify">"DSA training improved my problem-solving and logical thinking skills. Concepts were taught step-by-step with coding practice. It prepared me well for technical interviews."</p>
            </div>
          </div>

          <div class="ftco-testimonial-1">
            <div class="ftco-testimonial-vcard d-flex align-items-center mb-4">
              <img src="images/person_4.jpg" alt="Image" class="img-fluid mr-3">
              <div>
                <h3>Anjali Verma</h3>
                <span>Machine Learning</span>
              </div>
            </div>
            <div>
              <p class="text-justify">"The machine learning course provided a strong foundation in algorithms and applications. Practical projects helped connect theory with real-world use cases. The learning experience was highly valuable."</p>
            </div>
          </div>

        </div>
        
      </div>
    </div>
    

    <div class="section-bg style-1" style="background-image: url('images/hero_1.jpg');">
      <div class="container">
        <div class="row">
          <div class="col-lg-4 col-md-6 mb-5 mb-lg-0">
            <span class="icon flaticon-mortarboard"></span>
            <h3>Our Philosphy</h3>
            <p class="text-justify">Our philosophy is to empower students with practical knowledge and real-world skills that prepare them for successful careers. We believe in quality education, hands-on training, and continuous learning to transform passion into professional excellence.
</p>
          </div>
          <div class="col-lg-4 col-md-6 mb-5 mb-lg-0">
            <span class="icon flaticon-school-material"></span>
            <h3>Academics Principle</h3>
            <p class="text-justify">Our academic principle is built on delivering industry-oriented education with a strong focus on practical learning and skill development. We emphasize discipline, innovation, and continuous improvement to ensure every student achieves academic excellence and career success.
</p>
          </div>
          <div class="col-lg-4 col-md-6 mb-5 mb-lg-0">
            <span class="icon flaticon-library"></span>
            <h3>Key of Success</h3>
            <p class="text-justify">Our key to success lies in continuous learning, practical experience, and dedication to excellence. By combining the right guidance, strong skills, and a positive mindset, we turn opportunities into achievements.
</p>
          </div>
        </div>
      </div>
    </div>
    
    <div class="news-updates">
  <div class="container">
    <div class="row">
      <div class="col-lg-9">
        <div class="section-heading">
          <h2 class="text-black">News &amp; Updates</h2>
          <a href="#">Read All News</a>
        </div>

        <div class="row">

          <!-- Main Big News -->
          <div class="col-lg-6">
            <div class="post-entry-big">
              <a href="#" class="img-link">
                <img src="image/course_3.jpg" alt="MERN Stack" class="img-fluid">
              </a>
              <div class="post-content">
                <div class="post-meta"> 
                  <a href="#">Feb 7, 2026</a>
                  <span class="mx-1">/</span>
                  <a href="#">Courses</a>, <a href="#">New Batch</a>
                </div>
                <h3 class="post-heading">
                  <a href="#">New MERN Stack Batch Starting from 15th Feb 2026</a>
                </h3>
                <p>Enroll now and learn MongoDB, Express, React & Node with live projects and placement support.</p>
              </div>
            </div>
          </div>

          <!-- Side News -->
          <div class="col-lg-6">

            <div class="post-entry-big horizontal d-flex mb-4">
              <a href="#" class="img-link mr-4">
                <img src="image/course_6.jpg" alt="Placement" class="img-fluid">
              </a>
              <div class="post-content">
                <div class="post-meta">
                  <a href="#">Feb 2, 2026</a>
                  <span class="mx-1">/</span>
                  <a href="#">Placement</a>
                </div>
                <h3 class="post-heading">
                  <a href="#">10 Students Placed in Top IT Companies</a>
                </h3>
              </div>
            </div>

            <div class="post-entry-big horizontal d-flex mb-4">
              <a href="#" class="img-link mr-4">
                <img src="image/course_5.jpg" alt="Python Workshop" class="img-fluid">
              </a>
              <div class="post-content">
                <div class="post-meta">
                  <a href="#">Jan 28, 2026</a>
                  <span class="mx-1">/</span>
                  <a href="#">Workshop</a>
                </div>
                <h3 class="post-heading">
                  <a href="#">Free Python & Data Science Workshop Conducted Successfully</a>
                </h3>
              </div>
            </div>

            <div class="post-entry-big horizontal d-flex mb-4">
              <a href="#" class="img-link mr-4">
                <img src="image/course_4.jpg" alt="DSA" class="img-fluid">
              </a>
              <div class="post-content">
                <div class="post-meta">
                  <a href="#">Jan 20, 2026</a>
                  <span class="mx-1">/</span>
                  <a href="#">Admissions</a>
                </div>
                <h3 class="post-heading">
                  <a href="#">Admissions Open for Java, DSA & Machine Learning</a>
                </h3>
              </div>
            </div>

          </div>
        </div>
      </div>
    </div>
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