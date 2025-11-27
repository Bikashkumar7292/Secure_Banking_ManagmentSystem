package com.nit.bank;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;

import com.nit.Userbean.CustomerBean;
import com.nit.Userbean.TransactionBean;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/clogin")
public class CustomerLoginServlet extends HttpServlet {
@SuppressWarnings("unused")
@Override
protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
			CustomerBean user=new CustomerLoginDAO().login(req.getParameter("uname"), req.getParameter("upassword"));
			
			
			
			HttpSession session = req.getSession();
			PrintWriter pw = res.getWriter();
			res.setContentType("text/html");
			if(user==null) {
				pw.println("<center><h3> Invalid Credential try Again!!!</h3></center>");
				req.getRequestDispatcher("log.html").include(req, res);
			}
			else {
				ArrayList<TransactionBean> al = new TransactionHistory().getTranstion(user.getAccno());
				String name=user.getU_name();
				session.setAttribute("name", name);
				session.setAttribute("user", user);
				session.setAttribute("accn", user.getAccno());
				if(al==null) {
					
				}
				else {
				session.setAttribute("al", al);
				}
				
				req.getRequestDispatcher("dashbord.jsp").forward(req, res);
				
			}
			
}
}
