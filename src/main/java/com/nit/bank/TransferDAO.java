package com.nit.bank;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.nit.ConnectionDAO.ConnectionProvider;

public class TransferDAO {

    public int transfer(String saccn, String racc, int amt, String desc) {
        PreparedStatement stmt = null, stmt2 = null, stmt3 = null, stmt4 = null, stmt1 = null;
        ResultSet rs = null;
        int row = 0;

        try {
            Connection con = ConnectionProvider.connect();
            con.setAutoCommit(false);

            // fetch sender data
            stmt = con.prepareStatement("select * from absbank where PHONE_NUMBER=? or ACCOUNT_NUMBER=?");
            stmt.setString(1, saccn);
            stmt.setString(2, saccn);
            rs = stmt.executeQuery();

            if (rs.next()) {

                int balance = rs.getInt(8);

                if (balance < amt) {
                    con.rollback();
                    return 0;  // insufficient funds
                }

                // DEBIT sender
                stmt2 = con.prepareStatement(
                    "update absbank set BALANCE = BALANCE - ? where PHONE_NUMBER=? or ACCOUNT_NUMBER=?");
                stmt2.setInt(1, amt);
                stmt2.setString(2, saccn);
                stmt2.setString(3, saccn);

                int debitUpdate = stmt2.executeUpdate();
                if (debitUpdate <= 0) {
                    con.rollback();
                    return 0;
                }

                // Insert DEBIT transaction
                stmt4 = con.prepareStatement(
                    "insert into BANK_TRANSACTIONS(SENDER_ACCOUNT,RECEIVER_ACCOUNT, AMOUNT, TXN_TYPE, DESCRIPTION,STATUS,TXN_DATE) values(?,?,?,?,?,?,sysdate)");
                stmt4.setString(1, saccn);
                stmt4.setString(2, racc);
                stmt4.setInt(3, amt);
                stmt4.setString(4, "debit");
                stmt4.setString(5, desc);
                stmt4.setString(6, "successs");
                stmt4.executeUpdate();

                // CREDIT receiver
                stmt1 = con.prepareStatement(
                    "update absbank set BALANCE = BALANCE + ? where PHONE_NUMBER=? or ACCOUNT_NUMBER=?");
                stmt1.setInt(1, amt);
                stmt1.setString(2, racc);
                stmt1.setString(3, racc);

                int creditUpdate = stmt1.executeUpdate();
                if (creditUpdate <= 0) {
                    con.rollback();
                    return 0;
                }

                // Insert CREDIT transaction
                stmt3 = con.prepareStatement(
                    "insert into BANK_TRANSACTIONS(SENDER_ACCOUNT,RECEIVER_ACCOUNT, AMOUNT, TXN_TYPE, DESCRIPTION,STATUS,TXN_DATE) values(?,?,?,?,?,?,sysdate)");
                stmt3.setString(1, saccn);
                stmt3.setString(2, racc);
                stmt3.setInt(3, amt);
                stmt3.setString(4, "credit");
                stmt3.setString(5, desc);
                stmt3.setString(6, "success");
                stmt3.executeUpdate();

                con.commit();
                row = 1;
            }

        } catch (Exception e) {
            e.printStackTrace();
            row = 0;
        }

        return row;
    }
}
