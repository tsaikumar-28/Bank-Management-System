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

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String username=request.getParameter("username");
        String password=request.getParameter("password");

        try{

            Connection con=DBConnection.getConnection();

            String query=
            "select * from bank_users where username=? and password=?";

            PreparedStatement ps=con.prepareStatement(query);

            ps.setString(1,username);
            ps.setString(2,password);

            ResultSet rs=ps.executeQuery();

            if(rs.next()){

                HttpSession session=request.getSession();

                session.setAttribute("username",username);

                response.sendRedirect("dashboard.jsp");
            }
            else{
                response.getWriter().println("Invalid Login");
            }

        }catch(Exception e){
            e.printStackTrace();
        }
    }
}