package com.nit.bank;

import java.io.IOException;
import java.util.ArrayList;

import com.nit.Userbean.TransactionBean;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/viewTrans")
public class ViewTranscation extends HttpServlet {
@SuppressWarnings("unused")
@Override
protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
	HttpSession session = req.getSession(false);
	@SuppressWarnings("unchecked")
	ArrayList<TransactionBean> al = (ArrayList<TransactionBean>)session.getAttribute("al");
	if(session==null) {
		req.getRequestDispatcher("log.html").forward(req, res);
	}
	else {
		if(al==null) {
			
		}
		else {
			req.getRequestDispatcher("view.jsp").forward(req, res);
		}
	}
}
}
