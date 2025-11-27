<%@page import="com.nit.Userbean.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Profile - SecureBank</title>

<style>

    body {
        margin: 0;
        padding: 0;
        background: #f1f4f9;
        font-family: Arial, sans-serif;
    }

    /* Navbar */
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

    /* Main Profile Card */
    .profile-card {
        width: 55%;
        background: white;
        padding: 35px;
        margin: 50px auto;
        border-radius: 14px;
        box-shadow: 0 8px 30px rgba(0,0,0,0.15);
    }

    .profile-header {
        font-size: 26px;
        color: #073f93;
        font-weight: bold;
        display: flex;
        align-items: center;
        gap: 12px;
        border-bottom: 1px solid #eee;
        padding-bottom: 12px;
        margin-bottom: 25px;
    }

    .profile-row {
        display: flex;
        justify-content: space-between;
        margin-bottom: 18px;
        padding: 0 10px;
    }

    .profile-row div {
        width: 48%;
        font-size: 16px;
    }

    .label {
        font-weight: bold;
        color: #333;
    }

    .value {
        color: #222;
        margin-top: 4px;
        display: block;
    }

    .balance {
        color: #0a8a0a;
        font-weight: bold;
    }

    .btn-container {
        margin-top: 25px;
        text-align: center;
    }

    .btn {
        padding: 10px 22px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        margin: 5px;
        font-size: 14px;
        font-weight: bold;
        text-decoration: none;
        display: inline-block;
    }

    .btn-back {
        background: #073f93;
        color: white;
    }

    .btn-edit {
        background: #ffcc00;
        color: black;
    }

</style>

</head>
<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="logo">💳 SecureBank</div>

    <div class="menu">
        <a href="dashbord.jsp">Dashboard</a>
        <a href="viewTrans">Transactions</a>
        <a href="profile.jsp" class="active">Profile</a>
        <a href="transfer.html">Send Money</a>
        <a href="#">Apply Loan</a>
        <a class="logout-btn" href="logout">Logout</a>
    </div>
</div>

<%
CustomerBean user = (CustomerBean)session.getAttribute("user");
%>

<!-- Profile Card -->
<div class="profile-card">

    <div class="profile-header">
        <span style="font-size:30px; color:#4a148c;">👤</span>
        Your Profile
    </div>

    <div class="profile-row">
        <div>
            <span class="label">Full Name:</span>
            <span class="value"><%=user.getF_name() %></span>
        </div>
        <div>
            <span class="label">Email:</span>
            <span class="value"><%=user.getEmail() %></span>
        </div>
    </div>

    <div class="profile-row">
        <div>
            <span class="label">Username:</span>
            <span class="value"><%=user.getU_name() %></span>
        </div>
        <div>
            <span class="label">Account Number:</span>
            <span class="value"><%=user.getAccno() %></span>
        </div>
    </div>

    <div class="profile-row">
        <div>
            <span class="label">Balance:</span>
            <span class="value balance">₹ <%=user.getBalance() %></span>
        </div>
        <div>
            <span class="label">Phone Number:</span>
            <span class="value"><%=user.getPhone() %></span>
        </div>
    </div>

    <div class="btn-container">
        <a href="dashbord.jsp" class="btn btn-back">⬅ Back to Dashboard</a>
        <a href="Profileedit.jsp" class="btn btn-edit">Edit</a>
    </div>

</div>

</body>
</html>
