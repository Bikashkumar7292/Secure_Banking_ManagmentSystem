<%@page import="com.nit.Userbean.TransactionBean"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transactions</title>
</head>

<style>
    body {
        margin: 0;
        padding: 0;
        background: #e7f0ff;
        font-family: Arial, sans-serif;
        overflow-x: hidden;
        text-align: center;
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

    .menu a:hover {
        background: rgba(255, 255, 255, 0.25);
    }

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

    /* Center Table */
    .table-container {
        margin: 40px auto;
        width: 80%;
        margin-bottom: 20px; /* Added 20px space below table */
    }

    table {
        width: 100%;
        background: white;
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0 4px 15px rgba(0,0,0,0.15);
        border-collapse: collapse;
    }

    th {
        background: #073f93;
        color: white;
        padding: 12px;
        font-size: 15px;
        text-align: left;
    }

    td {
        padding: 12px;
        font-size: 14px;
        border-bottom: 1px solid #e5e5e5;
    }

    /* Alternating row colors */
    tr:nth-child(even) { background: #f4f8ff; }
    tr:nth-child(odd) { background: #ffffff; }

    /* Hover effect */
    tr:hover {
        background: #dde8ff;
        transition: 0.25s ease-in-out;
    }

    /* Dark Green SUCCESS button */
    .status-success {
        background: #0a8a0a;
        color: #ffffff;
        padding: 6px 18px;
        font-weight: bold;
        border-radius: 8px;
        text-transform: uppercase;
        font-size: 13px;
        display: inline-block;
        box-shadow: 0 2px 6px rgba(0,0,0,0.2);
    }

    /* FAILED badge */
    .status-failed {
        background: #ffd6d6;
        padding: 6px 18px;
        color: #d60000;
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


<body>

<div class="navbar">
    <div class="logo">💳 SecureBank</div>

    <div class="menu">
        <a href="dashbord.jsp" >Dashboard</a>
        <a href="viewTrans" class="active">Transactions</a>
        <a href="viewProfile.jsp">Profile</a>
        <a href="transfer.html">Send Money</a>
        <a href="#">Apply Loan</a>
        <a class="logout-btn" href="logout">Logout</a>
    </div>
</div>

<div class="table-container">
<%
ArrayList<TransactionBean> al = (ArrayList<TransactionBean>)session.getAttribute("al");
%>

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
        for (TransactionBean tb : al) {

            // Status color classes
            String statusClass = tb.getStatus().equalsIgnoreCase("success")
                                ? "status-success"
                                : "status-failed";
    %>
        <tr>
            <td><%= tb.getDate() %></td>
            <td><%= tb.getDesc() %></td>
            <td><%= tb.getTtype() %></td>
            <td>₹ <%= tb.getAmount() %></td>
            <td><span class="<%= statusClass %>"><%= tb.getStatus() %></span></td>
        </tr>
    <%
        }
    }
    %>

</table>
</div>

</body>
</html>
