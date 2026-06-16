<%
String user=(String)session.getAttribute("username");

if(user==null){
    response.sendRedirect("login.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Dashboard</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

	<div class="container">
	
	<h2>Welcome <%=user%></h2>
	
	<a class="dashboard-btn" href="deposit.jsp">
	Deposit Amount
	</a>
	
	<a class="dashboard-btn" href="withdraw.jsp">
	Withdraw Amount
	</a>
	
	<a class="dashboard-btn" href="balance.jsp">
	Check Balance
	</a>
	
	<a class="dashboard-btn" href="miniStatement.jsp">
	Mini Statement
	</a>
	
	<a class="dashboard-btn" href="logout.jsp">
	Logout
	</a>
	
	</div>

</body>
</html>