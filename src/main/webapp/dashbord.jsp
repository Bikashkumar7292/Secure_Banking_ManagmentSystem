<%@page import="com.nit.Userbean.TransactionBean"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.nit.Userbean.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>SecureBank | Dashboard</title>

<style>
    body {
        margin: 0;
        padding: 0;
        background: #e7f0ff;
        font-family: Arial, sans-serif;
        overflow-x: hidden;
    }

    .navbar {
        width: 100%;
        background: #073f93;
        padding: 12px 30px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        color: white;
        box-sizing: border-box;
    }

    .logo {
        font-size: 22px;
        font-weight: bold;
        display: flex;
        gap: 8px;
        align-items: center;
    }

    .menu a {
        color: white;
        text-decoration: none;
        margin-left: 22px;
        font-size: 15px;
        padding: 6px 10px;
        border-radius: 4px;
        transition: 0.25s ease-in-out;
    }

    .menu a:hover { background: rgba(255, 255, 255, 0.25); }

    .active {
        background: #ffcc00;
        color: black !important;
        font-weight: bold;
    }

    .logout-btn {
        background: #ffcc00;
        padding: 8px 16px;
        color: black;
        border-radius: 6px;
        text-decoration: none;
        font-weight: bold;
        margin-left: 20px;
        font-size: 15px;
    }

    .container {
        padding: 25px 60px;
        max-width: 1200px;
        margin: auto;
    }

    .welcome-card {
        background: white;
        padding: 20px;
        border-radius: 12px;
        text-align: center;
        box-shadow: 0 4px 15px rgba(0,0,0,0.15);
        margin-bottom: 25px;
    }

    .welcome-card h2 { color: #0b2e72; font-size: 22px; }

    .flex-box {
        display: flex;
        justify-content: space-between;
        gap: 20px;
        flex-wrap: wrap;
    }

    .card {
        flex: 1;
        min-width: 280px;
        background: white;
        padding: 20px;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.12);
        text-align: center;
    }

    .card h3 { margin-bottom: 8px; color: #000; }

    .balance {
        font-size: 26px;
        color: #073f93;
        font-weight: bold;
    }

    .transfer-btn {
        background: #0b63f3;
        padding: 10px 18px;
        border-radius: 6px;
        color: white;
        text-decoration: none;
        font-size: 15px;
        transition: 0.25s;
    }
    .transfer-btn:hover { background: #094ec2; }

    h2.section-title {
        margin-top: 35px;
        margin-bottom: 10px;
        color: #0b2e72;
        font-size: 18px;
    }

    table {
        width: 100%;
        background: white;
        border-radius: 10px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.15);
        border-collapse: collapse;
    }

    th {
        background: #073f93;
        color: white;
        padding: 10px;
        font-size: 14px;
    }

    td {
        padding: 10px;
        font-size: 14px;
    }

    /* Alternating row colors */
    table tr:nth-child(even) { background: #f4f8ff; }
    table tr:nth-child(odd) { background: #ffffff; }

    /* Hover effect */
    table tr:hover {
        background: #dde8ff;
        transition: 0.25s ease-in-out;
    }

    /* Green SUCCESS badge */
    .success-badge {
        background: #d6fcd6;
        color: #0b8f0b;
        padding: 6px 14px;
        font-weight: bold;
        border-radius: 8px;
        text-transform: uppercase;
        font-size: 13px;
        display: inline-block;
    }

    .no-data {
        text-align: center;
        padding: 18px;
        color: #666;
    }

</style>
</head>

<body>

<%
CustomerBean user = (CustomerBean) session.getAttribute("user");
String name = (String) session.getAttribute("name");
String msg = (String) request.getAttribute("msg");
String lmsg=(String)request.getAttribute("lmsg");
ArrayList<TransactionBean> al = (ArrayList<TransactionBean>) session.getAttribute("al");

if (user == null) {
    response.sendRedirect("log.html");
    return;
}
%>

<!-- NAVBAR -->
<div class="navbar">
    <div class="logo">💳 SecureBank</div>

    <div class="menu">
        <a href="#" class="active">Dashboard</a>
        <a href="viewTrans">Transactions</a>
        <a href="viewProfile.jsp">Profile</a>
        <a href="transfer.html">Send Money</a>
        <a href="ApplyLoan.jsp">Apply Loan</a>
        <a class="logout-btn" href="logout">Logout</a>
    </div>
</div>

<!-- CONTENT -->
<div class="container">

    <div class="welcome-card">
    	<%if(msg==null){
    		
    		}
    		
    		else{%>
    		<h2><%=msg %></h2>
    		<%
    		
    		
    		}%>
    		<%if(lmsg==null){
    		
    		}
    		
    		else{%>
    		<h2><%=lmsg %></h2>
    		<%
    		
    		
    		}%>
    
        <h2>Welcome back, <%=name %> 👋</h2>
        <p>Account Number: <b><%=user.getAccno() %></b></p>
    </div>

    <div class="flex-box">
        <div class="card">
            <h3>Current Balance</h3>
            <div class="balance">₹ <%=user.getBalance() %></div>
        </div>

        <div class="card">
            <h3>Make a Transfer</h3>
            <a class="transfer-btn" href="transfer.html">Transfer Money</a>
        </div>
    </div>

    <h2 class="section-title">Recent Transactions</h2>

    <!-- ✅ MODIFIED TABLE -->
    <table>
        <tr>
            <th>Date</th>
            <th>Description</th>
            <th>Type</th>
            <th>Amount</th>
            <th>Status</th>
        </tr>

        <%
        if (al == null || al.size() == 0) {
        %>
            <tr>
                <td class="no-data" colspan="5">No recent transactions</td>
            </tr>
        <%
        } else {

            int count = 0;

            for (TransactionBean tb : al) {
                if (count >= 5) break;  // ✅ SHOW ONLY 5 TRANSACTIONS
                count++;
        %>

        <tr>
            <td><%= tb.getDate() %></td>
            <td><%= tb.getDesc() %></td>
            <td><%= tb.getTtype() %></td>
            <td>₹ <%= tb.getAmount() %></td>

            <!-- ✅ GREEN SUCCESS BADGE -->
            <td>
                <span class="success-badge">
                    <%= tb.getStatus().toUpperCase() %>
                </span>
            </td>
        </tr>

        <%
            }
        }
        %>

    </table>

</div>

</body>
</html>
