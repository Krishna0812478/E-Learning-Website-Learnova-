<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
<%@ page import="conn.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Learnova</title>
  <link rel="icon" href="https://s3-alpha.figma.com/hub/file/2234220057298753800/resized/1200x720/a0318f58-0601-47fc-9211-97359507b42d-cover.png" width="100%" height="100%">  <link rel="stylesheet" href="css/bootstrap.css">
<%@include file="nav.jsp"%>
</head>
<body>
<div class="container" style="margin-top:100px">
<%
        try {
            Connection dbs = Conn.getCon();
            String query = "SELECT * FROM registration where id=14";
            PreparedStatement ps = dbs.prepareStatement(query);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
        %>
<div class="card text-center">
  <div class="card-header">
    <%=rs.getString("course") %>
  </div>
  <div class="card-body">
    <p class="card-text text-justify"><%=rs.getString("description") %>.</p>
    <p class="text-justify">
  <p class="text-justify">
  A Java Full Stack refers to a development environment where Java is used for both
  the front-end and back-end layers of a web application.
</p>

<p class="text-justify"><strong>This includes:</strong></p>

<ul class="text-justify">
  <li><strong>Front-end:</strong> The visual interface (HTML, CSS, JavaScript, React, Angular, JSP)</li>
  <li><strong>Back-end:</strong> The core application logic (Servlets, Spring, REST APIs)</li>
  <li><strong>Database:</strong> Persistent storage (MySQL, PostgreSQL, MongoDB)</li>
</ul>

<p class="text-justify">
  A Java Full Stack Developer is therefore capable of building and maintaining every
  component required for a complete web application.
</p>

<h5 class="text-justify">Who is a Java Full Stack Developer?</h5>

<p class="text-justify">
  A Java Full Stack Developer is a professional proficient in developing all layers of an application:
</p>

<ul class="text-justify">
  <li>Frontend Layer:Builds responsive and interactive interfaces</li>
  <li>Backend Layer: Handles business logic, authentication, and API services</li>
  <li>Database Layer: Manages data storage, retrieval, and integration</li>
</ul>

<h5 class="text-justify">Key Responsibilities</h5>

<ul class="text-justify">
  <li>Design and develop user interfaces</li>
  <li>Implement robust backend services and APIs</li>
  <li>Manage server configurations and database interactions</li>
  <li>Optimize performance and ensure security</li>
  <li>Collaborate with cross-functional teams</li>
</ul>

<h5 class="text-justify">Salary Expectations</h5>

<p class="text-justify">
  In India, the average salary of a Java Full Stack Developer is ₹6.0 LPA,
  typically ranging from ₹3.0 LPA to ₹14.5 LPA.
</p>

<ul class="text-justify">
  <li>Entry-level developers: Around ₹5 LPA</li>
  <li>Experienced developers: ₹9–13 LPA depending on expertise and location</li>
</ul>

<h5 class="text-justify">Java Fundamentals</h5>

<h6 class="text-justify">1. Java Core Concepts</h6>

<ul class="text-justify">
  <li><strong>Decision-Making:</strong> if, if-else, switch statements</li>
  <li><strong>Methods:</strong> Parameters, return types, exceptions</li>
  <li><strong>OOP Concepts:</strong> Classes, Objects, Inheritance, Polymorphism, Abstraction, Encapsulation</li>
  <li><strong>Arrays:</strong> Initialization, traversal, sorting</li>
  <li><strong>Collections:</strong> List, Set, Queue, Map, ArrayList, HashMap</li>
  <li><strong>Generics:</strong> Type safety and reusability</li>
</ul>

<h6 class="text-justify">2. Multithreading</h6>

<ul class="text-justify">
  <li>Thread creation (Thread, Runnable)</li>
  <li>Synchronization and locks</li>
  <li>Thread pools and deadlock prevention</li>
</ul>

<h6 class="text-justify">3. Lambda Expressions</h6>
<p class="text-justify">
  Introduced in Java 8 for functional-style programming.
</p>

<h6 class="text-justify">4. File Handling</h6>
<ul class="text-justify">
  <li>Creating, reading, writing, deleting files</li>
  <li>Serialization</li>
</ul>

<h6 class="text-justify">5. Debugging</h6>
<p class="text-justify">
  Using breakpoints, variable inspection, and IDE tools.
</p>

<h5 class="text-justify">Git and Version Control</h5>
<ul class="text-justify">
  <li>Repositories, commits, branching, merging</li>
  <li>GitHub/GitLab collaboration</li>
</ul>

<h5 class="text-justify">JSP and Servlets</h5>
<ul class="text-justify">
  <li>Servlet lifecycle and MVC architecture</li>
  <li>JSP elements and directives</li>
  <li>Forms, JavaBeans, Session Management</li>
  <li>JSTL and template integration</li>
  <li>Database integration using JDBC</li>
</ul>

<h5 class="text-justify">Hibernate</h5>
<ul class="text-justify">
  <li>ORM mapping and annotations</li>
  <li>CRUD operations and HQL</li>
</ul>

<h5 class="text-justify">Spring Framework</h5>
<ul class="text-justify">
  <li>Dependency Injection</li>
  <li>Spring MVC</li>
  <li>Spring JDBC</li>
</ul>

<h5 class="text-justify">RESTful Web Services</h5>
<ul class="text-justify">
  <li>REST endpoints and HTTP methods</li>
  <li>Status codes and exception handling</li>
  <li>JSON/XML responses</li>
</ul>

<h5 class="text-justify">Spring Boot</h5>
<ul class="text-justify">
  <li>Auto-configuration</li>
  <li>Microservices and Spring Data JPA</li>
  <li>Service discovery and load balancing</li>
</ul>

<h5 class="text-justify">JUnit</h5>
<ul class="text-justify">
  <li>Unit testing and assertions</li>
  <li>Integration with Spring Boot</li>
</ul>

    </p>
  </div>
</div>
<%
            }
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
        %>
</div>
</body>
</html>