<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>

<head>

<title>Transactions</title>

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
}

.container{
max-width:1200px;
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
border-bottom:1px solid #ddd;
text-align:center;
}

th{
background:#34495e;
color:white;
}

tr:hover{
background:#f1f1f1;
}

.back{
margin-top:20px;
display:inline-block;
padding:10px 20px;
background:#2c3e50;
color:white;
text-decoration:none;
border-radius:5px;
}

</style>

</head>

<body>

<div class="header">
Transaction History
</div>

<div class="container">

<table>

<tr>
<th>ID</th>
<th>Sender</th>
<th>Receiver</th>
<th>Type</th>
<th>Amount</th>
<th>Date</th>
</tr>

<c:forEach var="t" items="${list}">

<tr>

<td>${t.id}</td>
<td>${t.senderAccount}</td>
<td>${t.receiverAccount}</td>
<td>${t.type}</td>
<td>₹ ${t.amount}</td>
<td>${t.date}</td>

</tr>

</c:forEach>

</table>

<a class="back" href="/admin/dashboard">Back</a>

</div>

</body>
</html>
