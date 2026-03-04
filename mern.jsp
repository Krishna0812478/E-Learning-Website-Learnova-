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
            String query = "SELECT * FROM registration where id=19";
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
    <div class="mean-content">

<div class="mern-content">

<p class="text-justify">
The MERN stack is a widely adopted full-stack development framework that simplifies the creation of modern web applications. Using JavaScript for both the frontend and backend enables developers to efficiently build robust, scalable, and dynamic applications.
</p>

<h5 class="text-justify">MERN Stack Components</h5>
<ul class="text-justify">
  <li><strong>MongoDB:</strong> Non-relational database</li>
  <li><strong>Express:</strong> NodeJS web server framework</li>
  <li><strong>React:</strong> JavaScript frontend library</li>
  <li><strong>Node:</strong> JavaScript runtime environment</li>
</ul>

<h4 class="text-justify">How MERN Stack Works?</h4>

<p class="text-justify">
The MERN stack is a JavaScript-based web development framework where all components work together seamlessly to build full-stack applications.
</p>

<h5 class="text-justify">MongoDB (Database)</h5>
<p class="text-justify">
MongoDB is a NoSQL document-based database used to store application data. It is flexible and scalable, making it ideal for managing large volumes of information.
</p>

<h5 class="text-justify">ExpressJS (Backend Framework)</h5>
<p class="text-justify">
ExpressJS is a NodeJS framework used to build APIs and handle HTTP requests. It acts as the server-side logic of the application.
</p>

<h5 class="text-justify">React (Frontend Library)</h5>
<p class="text-justify">
React is a JavaScript library used to build dynamic and interactive user interfaces. It handles the frontend components that users interact with.
</p>

<h5 class="text-justify">NodeJS (Runtime Environment)</h5>
<p class="text-justify">
NodeJS allows JavaScript to run on the server and powers the backend of MERN applications using an event-driven, non-blocking architecture.
</p>

<h4 class="text-justify">Roadmap to Become a MERN Stack Developer</h4>

<ul class="text-justify">
  <li>Learn HTML, CSS, and JavaScript fundamentals</li>
  <li>Learn React for building user interfaces</li>
  <li>Learn NodeJS as a JavaScript runtime</li>
  <li>Learn ExpressJS for backend and API development</li>
  <li>Learn MongoDB for database operations</li>
</ul>

<h4 class="text-justify">Getting Started with MERN Stack</h4>

<p class="text-justify">To begin a MERN stack project, you need the following:</p>

<ul class="text-justify">
  <li>Install NodeJS on your operating system</li>
  <li>Install a code editor (VS Code recommended)</li>
</ul>

<h4 class="text-justify">Setting Up a MERN Stack Project</h4>

<p class="text-justify">
To set up a MERN stack application, create separate folders for frontend and backend and define database schemas for data storage.
</p>

<ul class="text-justify">
  <li>Create frontend and backend directories</li>
  <li>Initialize React using <code>create-react-app</code></li>
  <li>Initialize backend using <code>npm init -y</code></li>
  <li>Install required backend dependencies</li>
</ul>

<h4 class="text-justify">MongoDB: Document-Oriented Database</h4>

<p class="text-justify">
MongoDB is a NoSQL database that stores data in JSON-like documents. It allows flexible schemas and easy scalability.
</p>

<h5 class="text-justify">Why Use MongoDB?</h5>

<ul class="text-justify">
  <li>Fast and efficient indexing</li>
  <li>Highly scalable</li>
  <li>JavaScript-based querying</li>
  <li>Schema-less design</li>
  <li>Easy data sharing</li>
  <li>Simple environment setup</li>
</ul>

<h4 class="text-justify">Express: Backend Framework</h4>

<p class="text-justify">
Express simplifies backend development by providing routing, middleware support, and efficient API creation.
</p>

<ul class="text-justify">
  <li>Asynchronous and single-threaded</li>
  <li>Fast and scalable</li>
  <li>Large developer community</li>
  <li>Built-in router for reusability</li>
</ul>

<h4 class="text-justify">React: Frontend Library</h4>

<p class="text-justify">
React is used to build single-page applications and dynamic user interfaces through reusable components.
</p>

<ul class="text-justify">
  <li>Virtual DOM for performance</li>
  <li>JSX for easier UI development</li>
  <li>Reusable components</li>
  <li>High performance</li>
  <li>Supports mobile development via React Native</li>
</ul>

<h4 class="text-justify">NodeJS: Runtime Environment</h4>

<p class="text-justify">
NodeJS enables server-side JavaScript execution and provides access to thousands of npm packages.
</p>

<ul class="text-justify">
  <li>Open-source runtime environment</li>
  <li>Single-threaded architecture</li>
  <li>Fast execution using V8 engine</li>
  <li>Highly scalable</li>
</ul>

<h4 class="text-justify">Benefits of Using the MERN Stack</h4>

<ul class="text-justify">
  <li><strong>Full-Stack JavaScript:</strong> One language for frontend and backend</li>
  <li><strong>High Scalability:</strong> Handles large traffic efficiently</li>
  <li><strong>High Performance:</strong> Non-blocking I/O operations</li>
  <li><strong>Developer-Friendly:</strong> Modular and reusable components</li>
  <li><strong>Large Ecosystem:</strong> Thousands of npm packages</li>
</ul>

</div>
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
</body>
</html>