<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>

<head>

<title>Customers</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<style>

body{
margin:0;
font-family:Arial;
background:#f4f6f9;
}

.header{
background:#2c3e50;
color:white;
padding:15px;
text-align:center;
font-size:20px;
}

.container{
max-width:1100px;
margin:auto;
padding:20px;
}

table{
width:100%;
border-collapse:collapse;
background:white;
box-shadow:0 2px 8px rgba(0,0,0,0.1);
}

th,td{
padding:12px;
text-align:center;
border-bottom:1px solid #ddd;
}

th{
background:#34495e;
color:white;
}

tr:hover{
background:#f1f1f1;
}

.delete{
color:white;
background:#e74c3c;
padding:6px 12px;
border-radius:4px;
text-decoration:none;
}

.delete:hover{
background:#c0392b;
}

.back{
display:inline-block;
margin-top:20px;
text-decoration:none;
background:#2c3e50;
color:white;
padding:10px 20px;
border-radius:5px;
}

</style>

</head>

<body>

<div class="header">
Customers List
</div>

<div class="container">

<table>

<tr>
<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Role</th>
<th>Action</th>
</tr>

<c:forEach var="c" items="${list}">

<tr>

<td>${c.id}</td>
<td>${c.name}</td>
<td>${c.email}</td>
<td>${c.role}</td>

<td>
<a class="delete" href="/admin/delete/${c.id}">Delete</a>
</td>

</tr>

</c:forEach>

</table>

<a class="back" href="/admin/dashboard">Back</a>

</div>

</body>
</html>
