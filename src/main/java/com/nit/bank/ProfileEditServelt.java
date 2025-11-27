package com.nit.bank;

import java.io.IOException;

import com.nit.Userbean.CustomerBean;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/profileEdit")
public class ProfileEditServelt extends HttpServlet {
	@SuppressWarnings("unused")
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
			HttpSession session = req.getSession(false);
			CustomerBean user=(CustomerBean)session.getAttribute("user");
		int row = new	EditProfileDAO().editProfile(req.getParameter("fname"), req.getParameter("mobile"), req.getParameter("email"), user.getAccno());
		
		if(session==null) {
			req.getRequestDispatcher("log.html").forward(req, res);
		}
		else {
			req.setAttribute("msg","Profile Updated");
			req.getRequestDispatcher("dashbord.jsp").forward(req, res);
		}
	}

}
