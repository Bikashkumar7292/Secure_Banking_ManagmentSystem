package com.nit.bank;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.nit.ConnectionDAO.ConnectionProvider;
import com.nit.Userbean.TransactionBean;

public class TransactionHistory {
	public ArrayList<TransactionBean> getTranstion(String acc) {
		ArrayList<TransactionBean> al=new ArrayList<TransactionBean>();
		
		try {
			Connection con=ConnectionProvider.connect();
			PreparedStatement stmt = con.prepareStatement("select * from BANK_TRANSACTIONS where SENDER_ACCOUNT=?");
			stmt.setString(1, acc);
					ResultSet rs = stmt.executeQuery();
					while(rs.next()) {
						TransactionBean bean = new TransactionBean();
						
						
						bean.setAmount(rs.getInt(4));
						bean.setTtype(rs.getString(5));
						bean.setDesc(rs.getString(6));
						bean.setStatus(rs.getString(7));
						bean.setDate(rs.getDate(8));
						al.add(bean);
						
					}
		}
		catch(Exception e){
			e.printStackTrace();
		} finally {
		}
		
		return al;
	}

}
