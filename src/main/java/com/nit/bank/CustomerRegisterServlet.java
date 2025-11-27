package com.nit.bank;

import java.io.IOException;
import java.io.PrintWriter;

import com.nit.Userbean.CustomerBean;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/cregister")
public class CustomerRegisterServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		PrintWriter pw = res.getWriter();
		res.setContentType("text/html");
		CustomerBean cust=new CustomerBean();
		cust.setF_name(req.getParameter("name"));
		cust.setEmail(req.getParameter("umail"));
		cust.setPhone(req.getParameter("uphone"));
		cust.setU_name(req.getParameter("uname"));
		
		if(req.getParameter("upassword").equals(req.getParameter("cpassword"))) {
			cust.setPass(req.getParameter("upassword"));

		}
		else {
			
			
			pw.println("Plz eneter passwor and confrim password same");
			req.getRequestDispatcher("register.html").forward(req, res);
			
			
		}
		if(req.getAttribute("box")=="t") {
			System.out.println(req.getAttribute("box")+" ");
			
		}
		else {
			pw.println("Plz Accept our terms and condition");
			req.getRequestDispatcher("register.html").include(req, res);
		}
	int row = new CustomerRegisterDAO().registerCustomer(cust);
	if(row==1) {
		pw.print("<h3>You register Successfully !!!</h3>");
		req.getRequestDispatcher("log.html").forward(req, res);
	
	}
	else {

		pw.println("Register is Failed try again");
		req.getRequestDispatcher("register.html").forward(req, res);
	
		
	}
		
	}
}
