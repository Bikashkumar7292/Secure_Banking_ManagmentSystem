package com.nit.bank;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.nit.ConnectionDAO.ConnectionProvider;
import com.nit.Userbean.AccountNumberGenerator;
import com.nit.Userbean.CustomerBean;

public class CustomerRegisterDAO {
	public int registerCustomer(CustomerBean cust) {
		int row=0;
		Connection con=ConnectionProvider.connect();
		try {
			
			PreparedStatement pstmt = con.prepareStatement("insert into absbank(FULL_NAME,EMAIL,USERNAME,PASSWORD,PHONE_NUMBER,ACCOUNT_NUMBER,BALANCE) values(?,?,?,?,?,?,?)");
			pstmt.setString(1, cust.getF_name());
			pstmt.setString(2, cust.getEmail());
			pstmt.setString(3, cust.getU_name());
			pstmt.setString(4, cust.getPass());
			pstmt.setString(5, cust.getPhone());
			String accountNo = AccountNumberGenerator.generateAccountNo();
			pstmt.setString(6, accountNo);
			pstmt.setInt(7, 15000);
		row=pstmt.executeUpdate();
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		
		
		
		
		
		return row;
	}

}
