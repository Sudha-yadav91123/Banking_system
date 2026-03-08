<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Register</title>
<link rel="stylesheet" href="/css/style.css">
</head>

<body>

<div class="auth-container">

<div class="card auth-card">

<h2>Create Bank Account</h2>
<br>
<form action="/register" method="post">

<input type="text" name="name" placeholder="Full Name" required>
<input type="email" name="email" placeholder="Email" required>
<input type="password" name="password" placeholder="Password" required>

<button type="submit">Register</button>

</form>

</div>
</div>

</body>
</html>
