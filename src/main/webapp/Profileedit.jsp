<%@page import="com.nit.Userbean.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile - SecureBank</title>

<style>

    body {
        margin: 0;
        padding: 0;
        background: #f1f4f9;
        font-family: Arial, sans-serif;
    }

    /* NAVBAR */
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
        align-items: center;
        gap: 8px;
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
        background: rgba(255,255,255,0.25);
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
    }

    /* FORM CARD */
    .edit-card {
        width: 40%;
        background: white;
        padding: 30px;
        margin: 50px auto;
        border-radius: 14px;
        box-shadow: 0 7px 25px rgba(0,0,0,0.15);
    }

    .edit-title {
        font-size: 24px;
        color: #073f93;
        font-weight: bold;
        margin-bottom: 20px;
        text-align: center;
    }

    label {
        font-weight: bold;
        color: #333;
    }

    input[type="text"] {
        width: 100%;
        padding: 12px;
        margin-top: 6px;
        margin-bottom: 16px;
        border-radius: 8px;
        border: 1px solid #c7c7c7;
        font-size: 15px;
        box-sizing: border-box;
    }

    input[type="text"]:focus {
        border-color: #073f93;
        outline: none;
        box-shadow: 0 0 6px rgba(7,63,147,0.3);
    }

    .btn-submit {
        width: 100%;
        background: #073f93;
        color: white;
        padding: 12px;
        border-radius: 8px;
        border: none;
        font-size: 16px;
        cursor: pointer;
        font-weight: bold;
        transition: 0.3s;
    }

    .btn-submit:hover {
        background: #094ec2;
    }

</style>

</head>
<body>

<!-- NAVBAR (same as before) -->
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

<!-- EDIT PROFILE CARD -->
<div class="edit-card">

    <div class="edit-title">✏️ Edit Profile</div>

    <form action="profileEdit" method="post">

        <label>Full Name</label>
        <input type="text" name="fname" value="<%= user.getF_name() %>" required>

        <label>Mobile Number</label>
        <input type="text" name="mobile" value="<%= user.getPhone() %>" required>

        <label>Email</label>
        <input type="text" name="email" value="<%= user.getEmail() %>" required>

        <button type="submit" class="btn-submit">Save Changes</button>
    </form>

</div>

</body>
</html>
