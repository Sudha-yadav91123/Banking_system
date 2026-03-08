<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<title>Login</title>
<link rel="stylesheet" href="/css/style.css">
</head>

<body>

	<c:if test="${not empty success}">
	    <div class="toast success">${success}</div>
	</c:if>

	<c:if test="${not empty error}">
	    <div class="toast error">${error}</div>
	</c:if>

<div class="auth-container">

<div class="card auth-card">

<h2>🏦 Banking Login</h2>
<br>
<form action="/login" method="post">

<input type="email" name="email" placeholder="Email" required>
<input type="password" name="password" placeholder="Password" required>

<button type="submit">Login</button>

</form>

<br>
<div class="center-link">
    <a href="/register">Create Account</a>
</div>


</div>
</div>

</body>
</html>
