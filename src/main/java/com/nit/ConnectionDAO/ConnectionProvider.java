package com.nit.ConnectionDAO;

import java.sql.Connection;
import java.sql.DriverManager;

public class ConnectionProvider {
	static Connection con=null;
	static {
		try {
			Class.forName(DBinfo.DBname);
			con = DriverManager.getConnection(DBinfo.DBUrl,DBinfo.DBusername,DBinfo.pass);
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		
	}
	public static Connection connect() {
		return con;
	}

}
