<!DOCTYPE html>
<html>
<head>
<title>Withdraw</title>
<link rel="stylesheet" href="style.css">
</head>
<style>
	a{
			display:inline-block;
			margin-top:20px;
			padding:10px 20px;
		    background:#007bff;
		    color:white;
		    text-decoration:none;
		    border-radius:8px;
		}

</style>

<body>

	<div class="container">
	
	<h2>Withdraw Amount</h2>
	
	<form action="WithdrawServlet" method="post">
	
	<input type="number" name="amount"
	placeholder="Enter Amount">
	
	<button type="submit">Withdraw</button>
	
	</form>
	<center>
		<a href="dashboard.jsp">
		Back To Dashboard
		</a>
	</div>

</body>
</html>