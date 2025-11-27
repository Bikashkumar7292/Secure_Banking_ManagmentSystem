package com.nit.bank;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/trans")
public class TransferServlet extends HttpServlet {
	
	@SuppressWarnings("unused")
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
			String accn = (String)session.getAttribute("accn");
			int row = new TransferDAO().transfer(accn, req.getParameter("racc"), Integer.parseInt(req.getParameter("amt")), req.getParameter("desc"));
			PrintWriter pw = res.getWriter();
			res.setContentType("text/html");
		if(session==null) {
			req.getRequestDispatcher("log.html").forward(req, res);
		}
		else {
			if(row>=1) {
				pw.print("Money transfer succefully");
				req.getRequestDispatcher("transfer.html").include(req, res);
			}
			else {
				pw.print("Money transfer failed");
				req.getRequestDispatcher("transfer.html").include(req, res);
			}
			
			
		}
	}

}
