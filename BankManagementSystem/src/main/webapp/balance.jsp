<%@page import="com.dao.DBConnection"%>
<%@ page import="java.sql.*" %>

<%
String username=(String)session.getAttribute("username");

Connection con=DBConnection.getConnection();

PreparedStatement ps=
con.prepareStatement(
"select balance from bank_users where username=?");

ps.setString(1,username);

ResultSet rs=ps.executeQuery();

double balance=0;

if(rs.next()){
    balance=rs.getDouble("balance");
}
%>

<!DOCTYPE html>
<html>
<head>

<title>Balance</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

	<div class="container">
	
	<h2>Available Balance</h2>
	
	<h1><%=balance%></h1>
	
	<a href="dashboard.jsp">Back</a>
	
	</div>

</body>
</html>