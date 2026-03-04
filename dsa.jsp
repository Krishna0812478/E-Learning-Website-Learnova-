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
            String query = "SELECT * FROM registration where id=21";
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

<div class="dsa-content">

<p class="text-justify">
DSA stands for <strong>Data Structures and Algorithms</strong>. Data structures define how data is stored and accessed, while algorithms focus on processing this data efficiently. Common data structures include Arrays, Linked Lists, Trees, and Heaps, whereas popular algorithms include Binary Search, Quick Sort, and Merge Sort.
</p>

<ul class="text-justify">
  <li>Forms the foundation of software like GPS systems, search engines, AI chatbots, gaming apps, databases, and web applications</li>
  <li>Top companies such as Google, Microsoft, Amazon, Apple, and Meta heavily emphasize DSA in interviews</li>
  <li>Improves logical thinking, problem-solving ability, and coding efficiency</li>
  <li>Recommended to learn at least one programming language before starting (C++, Java, Python, JavaScript, etc.)</li>
</ul>

<h4 class="text-justify">Recommended Step-by-Step DSA Roadmap</h4>

<div class="topic-box text-justify">
<strong>1. Logic Building</strong>
<p>After learning the basics of a programming language, focus on logic building to develop problem-solving skills.</p>
</div>

<div class="topic-box text-justify">
<strong>2. Time Complexity</strong>
<p>Analyzes the order of growth of time and space used by algorithms, usually in the worst-case scenario.</p>
</div>

<div class="topic-box text-justify">
<strong>3. Array</strong>
<p>A linear data structure with contiguous memory allocation, allowing constant-time access.</p>
</div>

<div class="topic-box text-justify">
<strong>4. Searching</strong>
<p>Used to locate specific elements within a dataset efficiently.</p>
</div>

<div class="topic-box text-justify">
<strong>5. Sorting</strong>
<p>Arranges elements in a specific order such as ascending or descending.</p>
</div>

<div class="topic-box text-justify">
<strong>6. Hashing</strong>
<p>Uses hash functions to convert input into fixed-size values for fast searching, insertion, and deletion.</p>
</div>

<div class="topic-box text-justify">
<strong>7. Two Pointer Technique</strong>
<p>Uses two indexes from different ends of an array to optimize searching problems.</p>
</div>

<div class="topic-box text-justify">
<strong>8. Sliding Window</strong>
<p>Efficiently calculates results for subarrays using previous computations.</p>
</div>

<div class="topic-box text-justify">
<strong>9. Prefix Sum</strong>
<p>Precomputes cumulative sums to answer range queries efficiently.</p>
</div>

<div class="topic-box text-justify">
<strong>10. String</strong>
<p>A sequence of characters, usually immutable, commonly used for text processing.</p>
</div>

<div class="topic-box text-justify">
<strong>11. Recursion</strong>
<p>A function calling itself to solve problems by breaking them into smaller parts.</p>
</div>

<div class="topic-box text-justify">
<strong>12. Matrix / Grid</strong>
<p>A two-dimensional array arranged in rows and columns.</p>
</div>
 
<div class="topic-box text-justify">
<strong>13. Linked List</strong>
<p>A linear data structure where elements are stored in nodes connected via pointers.</p>
</div>

<div class="topic-box text-justify">
<strong>14. Stack</strong>
<p>Follows the LIFO (Last In, First Out) principle.</p>
</div>

<div class="topic-box text-justify">
<strong>15. Queue</strong>
<p>Follows the FIFO (First In, First Out) principle.</p>
</div>

<div class="topic-box text-justify">
<strong>16. Deque</strong>
<p>A double-ended queue allowing insertion and deletion from both ends.</p>
</div>

<div class="topic-box text-justify">
<strong>17. Tree</strong>
<p>A hierarchical, non-linear structure used in file systems and databases.</p>
</div>

<div class="topic-box text-justify">
<strong>18. Heap</strong>
<p>A complete binary tree used to implement priority queues.</p>
</div>

<div class="topic-box text-justify">
<strong>19. Graph</strong>
<p>Represents relationships between entities using vertices and edges.</p>
</div>

<div class="topic-box text-justify">
<strong>20. Greedy Algorithm</strong>
<p>Builds solutions step-by-step by choosing the most optimal choice at each step.</p>
</div>

<div class="topic-box text-justify">
<strong>21. Dynamic Programming</strong>
<p>Solves problems by storing results of overlapping subproblems to avoid recomputation.</p>
</div>

<div class="topic-box text-justify">
<strong>22. Advanced Data Structures</strong>
<p>Includes Trie, Segment Tree, Red-Black Tree, and Binary Indexed Tree.</p>
</div>

<div class="topic-box text-justify">
<strong>23. Other Algorithms</strong>
<p class="text-justify">
Includes Bitwise Algorithms, Backtracking, Divide and Conquer, Branch and Bound,
Geometric Algorithms, and Randomized Algorithms.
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
</div>
</div>
</div>
</body>
</html>