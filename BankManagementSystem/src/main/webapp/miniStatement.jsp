<%@page import="com.dao.DBConnection"%>
<%@ page import="java.sql.*" %>

<%
		String username=
		(String)session.getAttribute("username");
		
		Connection con=DBConnection.getConnection();
		
		String query=
		"select * from transactions where username=? order by id desc";
		
		PreparedStatement ps=
		con.prepareStatement(query);
		
		ps.setString(1,username);
		
		ResultSet rs=ps.executeQuery();
		%>
		
		<!DOCTYPE html>
		<html>
		<head>
		
		<title>Mini Statement</title>
		
		<style>
		
		body{
		    font-family:Arial;
		    background:linear-gradient(to right,#4facfe,#00f2fe);
		}
		
		.container{
		    width:80%;
		    margin:40px auto;
		    background:white;
		    padding:30px;
		    border-radius:15px;
		    box-shadow:0 5px 15px rgba(0,0,0,0.3);
		}
		
		h2{
		    text-align:center;
		    margin-bottom:20px;
		}
		
		table{
		    width:100%;
		    border-collapse:collapse;
		}
		
		table th{
		    background:#007bff;
		    color:white;
		    padding:12px;
		}
		
		table td{
		    padding:12px;
		    text-align:center;
		    border-bottom:1px solid #ccc;
		}
		
		tr:hover{
		    background:#f1f1f1;
		}
		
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
		
		</head>
		
		<body>
		
		<div class="container">
		
		<h2>Mini Statement</h2>
		
		<table border="1">
		
		<tr>
		<th>Transaction ID</th>
		<th>Type</th>
		<th>Amount</th>
		<th>Date</th>
		</tr>
		
		<%
		while(rs.next()){
		%>
		
		<tr>
		
		<td>
		<%=rs.getInt("id")%>
		</td>
		
		<td>
		<%=rs.getString("type")%>
		</td>
		
		<td>
		 <%=rs.getDouble("amount")%>
		</td>
		
		<td>
		<%=rs.getDate("trans_date")%>
		</td>
		
		</tr>
		
		<%
		}
		%>
		
		</table>
		
		<center>
		<a href="dashboard.jsp">
		Back To Dashboard
		</a>
		
		
		</div>

</body>
</html>