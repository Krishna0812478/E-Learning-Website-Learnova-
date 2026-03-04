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
            String query = "SELECT * FROM registration where id=22";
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

<div class="ml-content">

<p class="text-justify">
Machine learning is a branch of artificial intelligence that enables algorithms to discover hidden patterns within datasets and make predictions on new, unseen data without being explicitly programmed for every task. It is widely used in areas such as image and speech recognition, natural language processing, recommendation systems, fraud detection, portfolio optimization, and task automation.
</p>

<h4 class="text-justify">Why Machine Learning Matters</h4>
<ul class="text-justify">
  <li><strong>Handles Massive Data:</strong> Machine learning processes large datasets efficiently and identifies patterns beyond human capability.</li>
  <li><strong>Adapts Dynamically:</strong> Models continuously improve as new data becomes available.</li>
  <li><strong>Drives Smarter Decisions:</strong> Enables data-driven decision-making in areas like fraud detection and customer behavior prediction.</li>
  <li><strong>Personalizes Experiences:</strong> Recommendation engines such as Netflix and Amazon tailor suggestions to individual users.</li>
</ul>

<h4 class="text-justify">Types of Machine Learning</h4>

<div class="ml-box text-justify">
<strong>1. Supervised Learning</strong>
<p class="text-justify">
Supervised learning uses labeled datasets where both input and output variables are known. The goal is to learn a mapping function that can predict outcomes for unseen data. It is commonly used in classification, regression, and forecasting problems.
</p>
</div>

<div class="ml-box text-justify">
<strong>2. Unsupervised Learning</strong>
<p class="text-justify">
Unsupervised learning works with unlabeled data where output values are not predefined. It focuses on identifying hidden patterns, relationships, or groupings within the data. Common use cases include clustering, dimensionality reduction, and anomaly detection.
</p>
</div>

<div class="ml-box text-justify">
<strong>3. Reinforcement Learning</strong>
<p class="text-justify">
Reinforcement learning is based on learning through interaction with an environment. An agent takes actions and receives rewards or penalties as feedback, aiming to maximize long-term rewards. It is widely used in robotics, autonomous systems, and game-playing algorithms.
</p>
</div>

<h4 class="text-justify">Real-World Applications of Machine Learning</h4>

<ul class="text-justify">
  <li><strong>Predictive Modeling:</strong> Helps businesses forecast customer behavior, sales trends, and disease risks.</li>
  <li><strong>Natural Language Processing:</strong> Powers chatbots, speech recognition, and language translation systems.</li>
  <li><strong>Computer Vision:</strong> Enables image and video analysis for self-driving cars, surveillance, and medical imaging.</li>
  <li><strong>Fraud Detection:</strong> Identifies suspicious activities in financial transactions and online platforms.</li>
  <li><strong>Recommendation Systems:</strong> Suggests products, content, or services based on user behavior and preferences.</li>
</ul>

<p class="text-justify">
Overall, machine learning has become an essential technology across industries. By enabling better use of data, it helps organizations improve decision-making, automate processes, and deliver personalized experiences to users.
</p>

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