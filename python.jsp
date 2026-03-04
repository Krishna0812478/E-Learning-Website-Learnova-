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
            String query = "SELECT * FROM registration where id=20";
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

<div class="python-content">

<p class="text-justify">
Python is one of the most popular programming languages. It is simple to use, packed with powerful features, and supported by a wide range of libraries and frameworks. Its clean and readable syntax makes it especially beginner-friendly.
</p>

<ul class="text-justify">
  <li>A high-level programming language used in data science, automation, AI, web development, and more</li>
  <li>Known for readability, making code easy to write, understand, and maintain</li>
  <li>Strong library support, reducing the need to build everything from scratch</li>
</ul>

<h4 class="text-justify">Basic Code Example</h4>
<p class="text-justify">The following program displays the message <strong>“Hello, World!”</strong> on the screen:</p>

<div class="code-box text-justify">
# Python Program to Print Hello World! <br>
print("Hello World!")
</div>

<p class="text-justify"><strong>Output:</strong> Hello World!</p>

<h4 class="text-justify">Why Learn Python?</h4>
<ul class="text-justify">
  <li>Requires fewer lines of code compared to languages like Java</li>
  <li>Provides frameworks such as Django and Flask for web development</li>
  <li>Offers libraries like Pandas, TensorFlow, and Scikit-learn for AI/ML and Data Science</li>
  <li>Cross-platform support (Windows, macOS, Linux)</li>
  <li>Used by top companies like Google, Netflix, and NASA</li>
  <li>High demand in software development, data science, and AI/ML roles</li>
</ul>

<h4 class="text-justify">Python Basics</h4>
<ul class="text-justify">
  <li>Introduction</li>
  <li>Applications</li>
  <li>Input and Output</li>
  <li>Variables and Operators</li>
  <li>Keywords and Data Types</li>
  <li>Conditional Statements and Loops</li>
</ul>

<h4 class="text-justify">Functions</h4>
<p class="text-justify">
Functions help organize code into reusable blocks. Python supports flexible function definitions, lambda functions, and functional programming utilities.
</p>

<ul class="text-justify">
  <li>Function Syntax and Parameters</li>
  <li>Global and Local Variables</li>
  <li>Recursion</li>
  <li>*args and **kwargs</li>
  <li>Lambda, Map, Reduce, Filter</li>
  <li>Decorators and Inner Functions</li>
</ul>

<h4 class="text-justify">Data Structures</h4>
<p class="text-justify">
Python provides powerful built-in data structures to store and manage data efficiently.
</p>

<ul class="text-justify">
  <li>Strings, Lists, Tuples</li>
  <li>Dictionaries and Sets</li>
  <li>Arrays and List Comprehension</li>
  <li>Collections Module (Counter, Deque, Heapq, OrderedDict)</li>
</ul>

<h4 class="text-justify">OOP Concepts</h4>
<p class="text-justify">
Python supports object-oriented programming to build scalable and modular applications.
</p>

<ul class="text-justify">
  <li>Classes and Objects</li>
  <li>Inheritance and Polymorphism</li>
  <li>Encapsulation and Abstraction</li>
  <li>Iterators</li>
</ul>

<h4 class="text-justify">Exception Handling & File Handling</h4>
<ul class="text-justify">
  <li>Built-in and User-defined Exceptions</li>
  <li>Reading and Writing Files</li>
  <li>OS and pathlib Modules</li>
  <li>Directory Management</li>
</ul>

<h4 class="text-justify">Database Handling</h4>
<ul class="text-justify">
  <li>Python with MySQL</li>
  <li>Python with MongoDB</li>
</ul>

<h4 class="text-justify">Python Libraries & Packages</h4>
<ul class="text-justify">
  <li>Built-in Modules</li>
  <li>DSA Libraries</li>
  <li>GUI Libraries</li>
</ul>

<h4 class="text-justify">Data Science with Python</h4>
<ul class="text-justify">
  <li><strong>Foundational:</strong> NumPy, Pandas, Matplotlib</li>
  <li><strong>Visualization:</strong> Seaborn, Statsmodels</li>
  <li><strong>Machine Learning:</strong> Scikit-learn, XGBoost, LightGBM</li>
  <li><strong>Deep Learning:</strong> TensorFlow, Keras, PyTorch</li>
</ul>

<h4 class="text-justify">Web Development with Python</h4>
<ul class="text-justify">
  <li><strong>Frameworks:</strong> Flask, Django</li>
  <li><strong>Database:</strong> SQLite, SQLAlchemy, Django ORM</li>
  <li><strong>Templates:</strong> Jinja2, Django Templates</li>
  <li><strong>API Development:</strong> Flask-RESTful, Django REST Framework</li>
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