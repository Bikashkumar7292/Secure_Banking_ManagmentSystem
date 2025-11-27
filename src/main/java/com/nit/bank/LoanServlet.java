package com.nit.bank;

import java.io.IOException;

import com.nit.Userbean.CustomerBean;
import com.nit.Userbean.LoanBean;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/loan")
public class LoanServlet extends HttpServlet {
@SuppressWarnings("unused")
@Override
protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
	
	
	HttpSession session = req.getSession(false);
	CustomerBean user=(CustomerBean)session.getAttribute("user");
	LoanBean loan=new LoanBean();
	loan.setAmount(Integer.parseInt( req.getParameter("amt")));
	loan.setLoanType(req.getParameter("sel"));
	loan.setDuration(Integer.parseInt(req.getParameter("month")));
	loan.setCustomerId(user.getCid());
	loan.setStatus("pending");
	int row= new LoanDAO().loanApply(loan);
	if(session==null) {
		req.getRequestDispatcher("log.html").forward(req, res);
	}
	else {
		if(row>=1) {
			req.setAttribute("lmsg", "Loan Appiled Succefully");
			req.getRequestDispatcher("dashbord.jsp").forward(req, res);
		}
		else {
			req.setAttribute("lmsg", "Loan Appiled failed");
			req.getRequestDispatcher("ApplyLoan.jsp").forward(req, res);
			
		}
		
		
	}
}
}
