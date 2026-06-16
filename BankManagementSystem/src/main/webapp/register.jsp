<!DOCTYPE html>
<html>
<head>
<title>Register</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

		<div class="container">
		
		<h2>User Registration</h2>
		
		<form action="RegisterServlet" method="post">
		
		<input type="text" name="fullname"
		placeholder="Full Name" required>
		
		<input type="text" name="username"
		placeholder="Username" required>
		
		<input type="password" name="password"
		placeholder="Password" required>
		
		<button type="submit">Register</button>
		
		</form>
		
		</div>

</body>
</html>