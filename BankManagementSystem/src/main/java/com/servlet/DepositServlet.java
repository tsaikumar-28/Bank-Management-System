package com.servlet;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.DBConnection;

@WebServlet("/DepositServlet")
public class DepositServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session=request.getSession();

        String username=
        (String)session.getAttribute("username");

        double amount=
        Double.parseDouble(request.getParameter("amount"));

        try{

            Connection con=DBConnection.getConnection();

            String query=
            "update bank_users set balance=balance+? where username=?";

            PreparedStatement ps=con.prepareStatement(query);

            ps.setDouble(1,amount);
            ps.setString(2,username);

            ps.executeUpdate();

            String tquery =
            		"insert into transactions(username,type,amount) values(?,?,?)";

            		PreparedStatement ps2 =
            		con.prepareStatement(tquery);

            		ps2.setString(1, username);
            		ps2.setString(2, "Deposit");
            		ps2.setDouble(3, amount);

            		ps2.executeUpdate();	
            
            
            response.sendRedirect("dashboard.jsp");

        }catch(Exception e){
            e.printStackTrace();
        }
    }
}