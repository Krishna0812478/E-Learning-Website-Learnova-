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
            String query = "SELECT * FROM registration where id=16";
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
    <div class="cpp-content">

<p class="text-justify">
C++ is a powerful and versatile programming language developed by Bjarne Stroustrup in the 1980s as an extension of the C language. It incorporates object-oriented programming features and is renowned for its high performance, making it widely used in operating systems, embedded systems, game development, and other performance-critical applications.
</p>

<h3 class="text-justify">Why Learn C++?</h3>
<ul class="text-justify">
  <li><strong>High Performance:</strong> Provides low-level memory access and efficient runtime.</li>
  <li><strong>Object-Oriented Programming:</strong> Supports encapsulation, inheritance, polymorphism, and abstraction.</li>
  <li><strong>Versatility:</strong> Used in system software, games, desktop and mobile applications.</li>
  <li><strong>Rich Library Support:</strong> STL and third-party libraries simplify complex tasks.</li>
  <li><strong>Career Opportunities:</strong> High demand in game development, finance, robotics, and embedded systems.</li>
</ul>

<h3 class="text-justify">Getting Started with C++</h3>

<h4 class="text-justify">Hello, World!</h4>
<pre class="text-justify">
#include &lt;iostream&gt;
using namespace std;

int main() {
    cout &lt;&lt; "Hello, World!" &lt;&lt; endl;
    return 0;
}
</pre>

<p class="text-justify">
This program demonstrates basic input-output operations using <code>iostream</code>. The <code>main()</code> function is the entry point of every C++ program.
</p>

<h3 class="text-justify">Core Concepts of C++</h3>

<h4 class="text-justify">1. Variables and Data Types</h4>
<pre class="text-justify">
int age = 25;
float height = 5.9;
char grade = 'A';
bool isStudent = true;
</pre>

<h4 class="text-justify">2. Operators in C++</h4>

<div class="cpp-box text-justify">
<strong class="text-justify">Arithmetic Operators</strong>
<pre class="text-justify">
int a = 10, b = 3;
cout &lt;&lt; a + b &lt;&lt; endl;
cout &lt;&lt; a - b &lt;&lt; endl;
cout &lt;&lt; a * b &lt;&lt; endl;
cout &lt;&lt; a / b &lt;&lt; endl;
cout &lt;&lt; a % b &lt;&lt; endl;
</pre>
</div>

<div class="cpp-box text-justify"">
<strong class="text-justify">Relational Operators</strong>
<pre class="text-justify">
int x = 5, y = 10;
cout &lt;&lt; (x == y) &lt;&lt; endl;
cout &lt;&lt; (x != y) &lt;&lt; endl;
cout &lt;&lt; (x &lt; y) &lt;&lt; endl;
</pre>
</div>

<div class="cpp-box text-justify"">
<strong class="text-justify">Logical Operators</strong>
<pre class="text-justify">
bool a = true, b = false;
cout &lt;&lt; (a && b) &lt;&lt; endl;
cout &lt;&lt; (a || b) &lt;&lt; endl;
cout &lt;&lt; (!a) &lt;&lt; endl;
</pre>
</div>

<h4 class="text-justify">3. Control Structures</h4>

<pre class="text-justify">
if (number > 0) {
    cout << "Positive";
} else {
    cout << "Non-positive";
}
</pre>

<pre class="text-justify">
for (int i = 0; i < 5; i++) {
    cout << i << " ";
}
</pre>

<h3 class="text-justify">Functions in C++</h3>

<p class="text-justify">
Functions help organize code into reusable blocks, improving readability and maintainability.
</p>

<pre class="text-justify">
int add(int a, int b) {
    return a + b;
}
</pre>

<h4 class="text-justify">Function Overloading</h4>
<pre class="text-justify">
int add(int a, int b);
double add(double a, double b);
</pre>

<h4 class="text-justify">Recursive Function</h4>
<pre class="text-justify">
int factorial(int n) {
    if (n <= 1) return 1;
    return n * factorial(n - 1);
}
</pre>

<h3 class="text-justify">Arrays in C++</h3>

<p class="text-justify">
Arrays store multiple values of the same data type in contiguous memory locations, allowing fast access using indices.
</p>

<pre class="text-justify">
int scores[5] = {10, 20, 30, 40, 50};
cout << scores[0];
</pre>

<h4 class="text-justify">2D Arrays</h4>
<pre class="text-justify">
int matrix[2][3] = {
    {1, 2, 3},
    {4, 5, 6}
};
</pre>

<h3 class="text-justify">Strings in C++</h3>

<p class="text-justify">
Strings can be handled using character arrays or the STL <code>string</code> class.
</p>

<pre class="text-justify">
string str = "Hello, World!";
cout << str;
</pre>

<h4 class="text-justify">Common String Operations</h4>
<pre class="text-justify">
string s1 = "Hello";
string s2 = "World";
cout << s1 + s2;
</pre>

<pre class="text-justify">
cout << s1.find("lo");
</pre>

<pre class="text-justify">
string sub = s1.substr(1, 3);
</pre>

<h3 class="text-justify">Conclusion</h3>
<p class="text-justify">
C++ remains one of the most important programming languages due to its performance, flexibility, and control over system resources. Mastering C++ builds a strong foundation for system programming, competitive coding, and advanced software development.
</p>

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
</body>
</html>