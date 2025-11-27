<%@page import="com.nit.Userbean.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Apply Loan | SecureBank</title>

<style>
    body {
        margin: 0;
        padding: 0;
        background: #e7f0ff;
        font-family: "Segoe UI", Arial, sans-serif;
    }

    /* Navbar */
    .navbar {
        width: 100%;
        background: #073f93;
        padding: 14px 40px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        color: white;
    }

    .logo {
        font-size: 22px;
        font-weight: bold;
    }

    .menu a {
        color: white;
        text-decoration: none;
        margin-left: 22px;
        padding: 8px 14px;
        border-radius: 6px;
        font-size: 15px;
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
        padding: 8px 18px;
        color: black;
        border-radius: 6px;
        font-weight: bold;
    }

    /* Center Card */
    .container {
        width: 100%;
        display: flex;
        justify-content: center;
        margin-top: 40px;
    }

    .card {
        width: 430px;
        background: white;
        padding: 30px;
        border-radius: 16px;
        box-shadow: 0px 4px 25px rgba(0,0,0,0.15);
        animation: fadeIn 0.4s ease-in-out;
        text-align: center;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(10px); }
        to   { opacity: 1; transform: translateY(0); }
    }

    h2 {
        color: #073f93;
        margin-bottom: 10px;
    }

    .welcome {
        font-size: 15px;
        margin-bottom: 22px;
        color: #444;
    }

    label {
        display: block;
        text-align: left;
        margin-top: 15px;
        font-size: 14px;
        font-weight: 500;
    }

    input, select {
        width: 100%;
        padding: 12px;
        margin-top: 6px;
        border: 1px solid #b3c7f7;
        border-radius: 8px;
        font-size: 15px;
        transition: 0.3s;
    }

    input:focus, select:focus {
        border-color: #073f93;
        box-shadow: 0px 0px 6px rgba(7,63,147,0.3);
        outline: none;
    }

    button {
        width: 100%;
        margin-top: 25px;
        background: #0b63f3;
        color: white;
        padding: 12px;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.25s;
    }

    button:hover {
        background: #094ec2;
    }
</style>
</head>

<body>

<!-- Navbar -->
<div class="navbar">
    <div class="logo">💳 SecureBank</div>

    <div class="menu">
        <a href="dashbord.jsp">Dashboard</a>
        <a href="viewTrans">Transactions</a>
        <a href="viewProfile.jsp">Profile</a>
        <a href="SendMoney.jsp">Send Money</a>
        <a href="ApplyLoan.jsp" class="active">Apply Loan</a>
        <a class="logout-btn" href="logout">Logout</a>
    </div>
</div>


<%
CustomerBean user = (CustomerBean)session.getAttribute("user");
String name = user.getF_name();
		 String lmsg=(String)request.getAttribute("lmsg");
%>

<div class="container">
    <div class="card">
    
        <h2>Apply For a Loan</h2>
        <div class="welcome">Welcome, <b><%=name%></b></div>
       <%if(lmsg==null){
    		
    		}
    		
    		else{%>
    		<h2><%=lmsg %></h2>
    		<%
    		
    		
    		}%>

        <form action="loan" method="post">

            <label>Loan Amount (₹)</label>
            <input type="number" name="amt" placeholder="Enter loan amount" required>

            <label>Select Loan Type</label>
            <select name="sel" required>
                <option value="">-- Select Loan Type --</option>
                <option value="home">Home Loan</option>
                <option value="gold">Gold Loan</option>
                <option value="car">Car Loan</option>
                <option value="education">Education Loan</option>
            </select>

            <label>Duration (Months)</label>
            <input type="number" name="month" placeholder="Enter duration in months" required>

            <button type="submit">Submit Application</button>

        </form>
    </div>
</div>

</body>
</html>
