<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<title>Dashboard</title>
<link rel="stylesheet" href="/css/style.css">

<style>

/* ===== Dashboard Only Layout ===== */

.account-row{
    display:flex;
    justify-content:space-between;
    align-items:center;
    flex-wrap:wrap;
}

.account-left{
    text-align:left;
}

.account-right{
    text-align:right;
}

.center-btn{
    text-align:center;
    margin-top:25px;
}

.center-btn a{
    display:inline-block;
    padding:12px 22px;
    color:white;
    border-radius:8px;
    text-decoration:none;
}

/* Mobile Responsive */
@media(max-width:768px){

    .account-row{
        flex-direction:column;
        align-items:flex-start;
        gap:10px;
    }

    .account-right{
        text-align:left;
    }
}

</style>

</head>

<body>

<!-- TOAST -->
<c:if test="${not empty success}">
    <div class="toast success">${success}</div>
</c:if>

<c:if test="${not empty error}">
    <div class="toast error">${error}</div>
</c:if>

<!-- NAVBAR -->
<div class="navbar">
    <h2>🏦 My Bank Dashboard</h2>
    <a href="/logout">Logout</a>
</div>

<div class="container">

<!-- ACCOUNT CARD -->
<div class="card account-row">

    <!-- LEFT SIDE -->
    <div class="account-left">
        <h3>Account Number</h3>
        <p>${account.accountNumber}</p>
    </div>

    <!-- RIGHT SIDE -->
    <div class="account-right">
        <h3>Available Balance</h3>
        <p class="balance">₹ ${account.balance}</p>
    </div>

</div>

<!-- ACTION GRID -->
<div class="grid">

<!-- Deposit -->
<div class="card">
<h3>Deposit Money</h3>
<br>
<form action="/deposit" method="post">
<input type="number" name="amount" placeholder="Amount" required>
<button type="submit">Deposit</button>
</form>
</div>

<!-- Withdraw -->
<div class="card">
<h3>Withdraw Money</h3>
<br>
<form action="/withdraw" method="post">
<input type="number" name="amount" placeholder="Amount" required>
<button type="submit">Withdraw</button>
</form>
</div>

<!-- Transfer -->
<div class="card">
<h3>Transfer Money</h3>
<br>
<form action="/transfer" method="post">
<input type="text" name="receiver" placeholder="Receiver Account No" required>
<input type="number" name="amount" placeholder="Amount" required>
<button type="submit">Transfer</button>
</form>
</div>

</div>

<!-- CENTER BUTTON -->
<div class="center-link">
    <a href="/transactions">View Transactions</a>
</div>

</div>

</body>
</html>
