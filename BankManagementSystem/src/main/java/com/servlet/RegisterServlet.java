package com.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.dao.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@javax.servlet.annotation.WebServlet("/RegisterServlet")
public class RegisterServlet extends javax.servlet.http.HttpServlet {

	protected void doPost(HttpServletRequest request,HttpServletResponse response)
            throws ServletException, IOException 
	{

        String fullname=request.getParameter("fullname");
        String username=request.getParameter("username");
        String password=request.getParameter("password");

        try
        {

            Connection con=DBConnection.getConnection();

            String query=
            "insert into bank_users(fullname,username,password,balance) values(?,?,?,0)";

            PreparedStatement ps=con.prepareStatement(query);

            ps.setString(1,fullname);
            ps.setString(2,username);
            ps.setString(3,password);

            int i=ps.executeUpdate();

            if(i>0)
            {
                response.sendRedirect("login.jsp");
            }

        }catch(Exception e)
        {
            e.printStackTrace();
        }
    }
}