<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>

<title>Admin Dashboard</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<style>

body{
margin:0;
font-family:Arial;
background:#f4f6f9;
}

.navbar{
background:#2c3e50;
color:white;
padding:15px;
text-align:center;
font-size:22px;
}

.container{
max-width:1000px;
margin:auto;
padding:30px;
}

.grid{
display:grid;
grid-template-columns:repeat(auto-fit,minmax(220px,1fr));
gap:20px;
margin-top:30px;
}

.card{
background:white;
padding:25px;
border-radius:8px;
text-align:center;
box-shadow:0 2px 8px rgba(0,0,0,0.1);
transition:0.3s;
}

.card:hover{
transform:translateY(-5px);
}

.card a{
text-decoration:none;
color:#2c3e50;
font-size:18px;
font-weight:bold;
}

.logout{
margin-top:30px;
text-align:center;
}

.logout a{
text-decoration:none;
background:#e74c3c;
color:white;
padding:10px 20px;
border-radius:5px;
}

.logout a:hover{
background:#c0392b;
}

</style>

</head>

<body>

<div class="navbar">
Admin Dashboard
</div>

<div class="container">

<div class="grid">

<div class="card">
<a href="/admin/customers">View Customers</a>
</div>

<div class="card">
<a href="/admin/accounts">View Accounts</a>
</div>

<div class="card">
<a href="/admin/transactions">View Transactions</a>
</div>

<div class="card">
<a href="/dashboard">User Dashboard</a>
</div>

</div>

<div class="logout">
<a href="/logout">Logout</a>
</div>

</div>

</body>
</html>
