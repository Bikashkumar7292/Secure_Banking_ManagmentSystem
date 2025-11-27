package com.nit.bank;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.nit.ConnectionDAO.ConnectionProvider;

public class EditProfileDAO {
	public int editProfile(String name,String mobile,String email,String id) {
		int row=0;
		
		
		try {
			Connection con = ConnectionProvider.connect();
			PreparedStatement pstmt = con.prepareStatement("update absbank set FULL_NAME =?,  EMAIL =?, PHONE_NUMBER =? where ACCOUNT_NUMBER=?");
			pstmt.setString(1, name);
			pstmt.setString(2, email);
			pstmt.setString(3, mobile);
			pstmt.setString(4, id);
			row = pstmt.executeUpdate();
			
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
		return row;
	}

}
