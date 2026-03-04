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
            String query = "SELECT * FROM registration where id=17";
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
    <div class="asp-content">

<p class="text-justify">
ASP.NET is a web application framework developed by Microsoft for building dynamic websites, web applications and web services. It runs on the .NET platform and provides a consistent programming model along with powerful tools for building secure, scalable and high-performance web solutions. ASP.NET supports multiple development approaches such as Web Forms, MVC, Web API and ASP.NET Core.
</p>

<h3 class="text-justify">ASP.NET Use Cases</h3>
<ul class="text-justify">
  <li>Enterprise-level web applications</li>
  <li>RESTful APIs for mobile and web clients</li>
  <li>Cloud-based and microservice applications</li>
  <li>Content management systems and portals</li>
</ul>

<h3 class="text-justify">Characteristics of ASP.NET</h3>
<ul class="text-justify">
  <li>Supports multiple programming languages like C# and VB.NET</li>
  <li>Provides server-side controls for interactive UI development</li>
  <li>Seamless data binding with databases</li>
  <li>Flexible development models for modern web applications</li>
</ul>

<h3 class="text-justify">Hello World Program</h3>

<pre class="text-justify">
var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.MapGet("/", () => "Hello world from ASP.NET!");

app.Run();
</pre>

<p class="text-justify"><strong>Output:</strong> Hello World from ASP.NET!</p>

<h3 class="text-justify">Setting Up ASP.NET Development Environment</h3>

<h4 class="text-justify">1. Install Visual Studio</h4>
<ul class="text-justify">
  <li>Download Visual Studio from official website</li>
  <li>Select ASP.NET and Web Development workload</li>
</ul>

<h4 class="text-justify">2. Install .NET SDK</h4>
<pre class="text-justify">
dotnet --version
</pre>

<h4 class="text-justify">3. Create New Project</h4>
<ul class="text-justify">
  <li>ASP.NET Web Application (.NET Framework)</li>
  <li>ASP.NET Core Web App (MVC / Razor Pages)</li>
</ul>

<h4 class="text-justify">4. Run the Project</h4>
<p class="text-justify">
Press <strong>F5</strong> or click Run. The application launches at
<code>https://localhost:5001</code>.
</p>

<h3 class="text-justify">ASP.NET Architecture</h3>

<h4 class="text-justify">Layers</h4>
<ul class="text-justify">
  <li><strong>Presentation Layer:</strong> UI using MVC Views, Razor Pages or Web Forms</li>
  <li><strong>Business Logic Layer:</strong> Handles validations and workflows</li>
  <li><strong>Data Access Layer:</strong> Manages database operations using EF or ADO.NET</li>
</ul>

<h4 class="text-justify">Supporting Components</h4>
<ul class="text-justify">
  <li>IIS – Hosts and processes HTTP requests</li>
  <li>ASP.NET Runtime – Manages request lifecycle</li>
  <li>Session, Caching and Security services</li>
</ul>

<h3 class="text-justify">Key Components</h3>
<ul class="text-justify">
  <li>Web Forms – Event-driven programming model</li>
  <li>MVC – Clean separation of Model, View and Controller</li>
  <li>Web API – HTTP-based services</li>
  <li>Razor Pages – Page-focused lightweight framework</li>
</ul>

<h3 class="text-justify">ASP.NET Application Lifecycle</h3>
<ul class="text-justify">
  <li>Application Start</li>
  <li>Request Processing</li>
  <li>Page / Controller Execution</li>
  <li>Response Generation</li>
  <li>Application End</li>
</ul>

<h3 class="text-justify">ASP.NET with Database (Entity Framework Core)</h3>

<h4 class="text-justify">Model Class</h4>
<pre class="text-justify">
public class Product
{
    public int Id { get; set; }
    public string Name { get; set; }
    public decimal Price { get; set; }
}
</pre>

<h4 class="text-justify">DbContext</h4>
<pre class="text-justify">
public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options)
        : base(options) { }

    public DbSet&lt;Product&gt; Products { get; set; }
}
</pre>

<h4 class="text-justify">CRUD Example</h4>
<pre class="text-justify">
public async Task<IActionResult> Index()
{
    var products = await _context.Products.ToListAsync();
    return View(products);
}
</pre>

<h3 class="text-justify">State Management in ASP.NET</h3>

<h4 class="text-justify">Client-side</h4>
<ul class="text-justify">
  <li>Cookies</li>
  <li>Query Strings</li>
  <li>Hidden Fields</li>
</ul>

<h4 class="text-justify">Server-side</h4>
<ul class="text-justify">
  <li>Session State</li>
  <li>Application State</li>
  <li>Caching</li>
</ul>

<h3 class="text-justify">Security Features</h3>
<ul class="text-justify">
  <li>Authentication and Authorization</li>
  <li>Data Encryption</li>
  <li>Input Validation</li>
  <li>Exception Handling</li>
</ul>

<h3 class="text-justify">Advantages of ASP.NET</h3>
<ul class="text-justify">
  <li>Compiled code for better performance</li>
  <li>Rich libraries and server controls</li>
  <li>Easy database integration</li>
  <li>Scalable and maintainable architecture</li>
</ul>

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