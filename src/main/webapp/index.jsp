<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Maven Web Application</title>

<style>
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial,Helvetica,sans-serif;
}

body{
background:#f5f7fa;
color:#333;
}

header{
background:#0f172a;
padding:18px 80px;
display:flex;
justify-content:space-between;
align-items:center;
position:sticky;
top:0;
}

.logo{
font-size:28px;
font-weight:bold;
color:#38bdf8;
}

nav a{
text-decoration:none;
color:white;
margin-left:25px;
font-size:17px;
transition:.3s;
}

nav a:hover{
color:#38bdf8;
}

.hero{
height:90vh;
background:linear-gradient(135deg,#2563eb,#1e3a8a);
display:flex;
justify-content:center;
align-items:center;
text-align:center;
color:white;
padding:20px;
}

.hero-content{
max-width:800px;
}

.hero h1{
font-size:60px;
margin-bottom:20px;
}

.hero p{
font-size:20px;
line-height:1.8;
margin-bottom:30px;
}

.btn{
display:inline-block;
padding:15px 35px;
background:white;
color:#2563eb;
text-decoration:none;
font-weight:bold;
border-radius:30px;
transition:.3s;
}

.btn:hover{
background:#38bdf8;
color:white;
}

section{
padding:80px;
}

.section-title{
text-align:center;
font-size:40px;
margin-bottom:50px;
color:#1e3a8a;
}

.cards{
display:grid;
grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
gap:25px;
}

.card{
background:white;
padding:30px;
border-radius:12px;
box-shadow:0 5px 15px rgba(0,0,0,.1);
transition:.3s;
}

.card:hover{
transform:translateY(-10px);
}

.card h3{
margin-bottom:15px;
color:#2563eb;
}

.tech{
display:flex;
flex-wrap:wrap;
justify-content:center;
gap:15px;
}

.tech span{
background:#2563eb;
color:white;
padding:12px 25px;
border-radius:30px;
font-weight:bold;
}

.server{
margin-top:50px;
text-align:center;
background:white;
padding:25px;
border-radius:10px;
box-shadow:0 5px 10px rgba(0,0,0,.1);
}

footer{
background:#0f172a;
color:white;
text-align:center;
padding:25px;
}
</style>

</head>

<body>

<header>

<div class="logo">
Simple WebApp
</div>

<nav>

<a href="#">Home</a>
<a href="#features">Features</a>
<a href="#technology">Technology</a>
<a href="#server">Server</a>

</nav>

</header>

<section class="hero">

<div class="hero-content">

<h1>Welcome to Maven Web Application</h1>

<p>
This application is built using JSP, Servlets, Maven and Apache Tomcat.
It is ready for deployment on AWS EC2.
</p>

<a href="#features" class="btn">
Explore
</a>

</div>

</section>

<section id="features">

<h2 class="section-title">Features</h2>

<div class="cards">

<div class="card">
<h3>JSP Pages</h3>
<p>Create dynamic web pages using Java Server Pages.</p>
</div>

<div class="card">
<h3>Servlet Support</h3>
<p>Process client requests using Java Servlets.</p>
</div>

<div class="card">
<h3>Maven Build</h3>
<p>Easy dependency management and WAR packaging.</p>
</div>

<div class="card">
<h3>AWS Ready</h3>
<p>Deploy directly to Apache Tomcat running on EC2.</p>
</div>

</div>

</section>

<section id="technology">

<h2 class="section-title">
Technology Stack
</h2>

<div class="tech">

<span>Java</span>
<span>JSP</span>
<span>Servlet</span>
<span>Maven</span>
<span>Tomcat</span>
<span>AWS EC2</span>

</div>

</section>

<section id="server">

<h2 class="section-title">
Server Information
</h2>

<div class="server">

<h3>Current Server Time</h3>

<p>

<%= new java.util.Date() %>

</p>

<br>

<h3>Java Version</h3>

<p>

<%= System.getProperty("java.version") %>

</p>

<br>

<h3>Operating System</h3>

<p>

<%= System.getProperty("os.name") %>

</p>

</div>

</section>

<footer>

<h3>Simple Maven Web Application</h3>

<p>

Running Successfully on Apache Tomcat

</p>

</footer>

</body>

</html>