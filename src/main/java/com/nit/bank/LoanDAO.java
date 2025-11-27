package com.nit.bank;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.nit.ConnectionDAO.ConnectionProvider;
import com.nit.Userbean.LoanBean;

public class LoanDAO {
	public int loanApply(LoanBean loan) {
		
		int row=0;
		try {
			
			Connection con = ConnectionProvider.connect();
			PreparedStatement stmt = con.prepareStatement(" insert into loans(CUSTOMER_ID,LOAN_TYPE, AMOUNT, DURATION,STATUS,APPLY_DATE) values(?,?,?,?,?,sysdate)");
			stmt.setInt(1, loan.getCustomerId());
			stmt.setString(2, loan.getLoanType());
			stmt.setInt(3, loan.getAmount());
			stmt.setInt(4, loan.getDuration());
			stmt.setString(5, loan.getStatus());
			row=stmt.executeUpdate();
			
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
		
		
		return row;
	}

}
