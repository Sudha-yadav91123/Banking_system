<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<title>Transactions</title>
<link rel="stylesheet" href="/css/style.css">
</head>

<body>

<div class="navbar">
<h2>Transaction History</h2>
<a href="/dashboard">Back</a>
</div>

<div class="container">

<div class="table-wrapper">
<div class="card">


<table>
<tr>
<th>ID</th>
<th>Sender</th>
<th>Receiver</th>
<th>Type</th>
<th>Amount</th>
<th>Date</th>
</tr>

<c:forEach items="${list}" var="t">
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

</div>
</div>
</div>

</body>
</html>
