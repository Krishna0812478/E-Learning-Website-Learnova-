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
            String query = "SELECT * FROM registration where id=15";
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
 <p style="text-align: justify;"> A Java Expert is a highly skilled software professional with deep knowledge of the Java programming language and its ecosystem. Java Experts are responsible for designing, developing, and maintaining scalable, secure, and high-performance applications. Due to Java’s platform independence, robustness, and wide adoption, Java Experts play a crucial role in enterprise software development, web applications, and cloud-based systems. </p> <p style="text-align: justify;"> A Java Expert possesses strong command over core Java concepts such as object-oriented programming, data types, exception handling, multithreading, collections framework, file handling, and memory management. A thorough understanding of the Java Virtual Machine (JVM) allows them to optimize application performance, manage memory efficiently, and ensure smooth execution across different platforms. </p> <p style="text-align: justify;"> In addition to core Java, a Java Expert is proficient in advanced frameworks and technologies including Spring, Spring Boot, Hibernate, Java EE, and RESTful web services. These frameworks enable the development of modern enterprise applications using layered architecture and microservices. Java Experts also work with databases using JDBC, JPA, and ORM tools to ensure reliable data persistence and efficient database operations. </p> <p style="text-align: justify;"> A Java Expert demonstrates excellent problem-solving and analytical skills, applying data structures and algorithms to build optimized solutions. They follow best coding practices, design patterns, secure coding standards, and unit testing methodologies. Familiarity with version control systems such as Git, build tools like Maven or Gradle, and CI/CD pipelines further enhances development efficiency and collaboration. </p> <p style="text-align: justify;"> Beyond technical expertise, a Java Expert effectively collaborates with cross-functional teams, understands business requirements, and translates them into reliable software solutions. Java Experts are widely employed in industries such as banking, finance, healthcare, e-commerce, and information technology, where scalability, performance, and security are critical. Their expertise makes them essential contributors to modern software development and digital transformation. </p>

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
</body>
</html>