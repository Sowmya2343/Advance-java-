<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width-device,initial-scale=1.0">
<title>Home Page</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"
 integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">


<style>
body{
background-color:lightblue;
}
.form{
display:flex;
}
</style>
</head>
<body>
<p class="display-2 text primary text-center m-5"> 
Student Registration Successfull!!</p>

<div style="display: flex; 
justify-content:center;
gap:25px;
margin-top:20px;">
<a href="index.jsp" class="m-3 p-4 bg-danger text-white fw-bold fs-5 rounded-4 text-decoration-none
shadow-lg">Add New student </a>
<form action="/miniproject/DisplayRecord">
<input type="submit" value="Display studtents info"class="m-3 p-4 bg-danger text-white fw-bold fs-5 rounded-4 
shadow-lg border-0">

<a href="updateStudent.jsp" 
   class="m-3 p-4 bg-warning text-white fw-bold fs-5 rounded-4 text-decoration-none shadow-lg">
   UpdateStudent
</a>
</form></div> 



<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
 integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
</body>
</html>