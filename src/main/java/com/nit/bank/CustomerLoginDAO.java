package com.nit.bank;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.nit.ConnectionDAO.ConnectionProvider;
import com.nit.Userbean.CustomerBean;

public class CustomerLoginDAO {
	public CustomerBean login(String name,String pass) {
		CustomerBean user=null;
		Connection con = ConnectionProvider.connect();
		try {
			PreparedStatement stmt = con.prepareStatement("select * from absbank where username=? and password=?");
			stmt.setString(1, name);
			stmt.setString(2, pass);
			ResultSet rs = stmt.executeQuery();
			if(rs.next()) {
				user=new CustomerBean();
				user.setCid(rs.getInt(1));
				user.setF_name(rs.getString(2));
				user.setEmail(rs.getString(3));
				user.setU_name(rs.getString(4));
				user.setPass(rs.getString(5));
				user.setPhone(rs.getString(6));
				user.setAccno(rs.getString(7));
				user.setBalance(rs.getString(8));
				
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return user;
	}

}
