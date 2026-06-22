
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome</title>
<style>
    body {
        font-family: Arial, sans-serif;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        /* height: 100vh; */
        /* background: #f4f6f9; */
    }
    h2 {
        color: #333;
    }
    p {
        color: #555;
    }
    button {
        background: white;
        /* color: white; */
        border: none;
        padding: 10px 20px;
        border-radius: 5px;
        font-size: 16px;
        cursor: pointer;
        margin-top: 20px;
    }
    .b1:hover {
        background: #0056b3;
        color: white;
    }
    .letstart{
    background: blue;
    color: white;
    }
    
    .div1{
    width: 70%;
    margin: auto;
    padding-top: 170px;
    }
    .div2{
    width: 70%;
    margin: auto;
    text-align: center;
    }
    h1{
    font-size: 25px;
    }
    img {
        /* display: block; */
        /* margin: 20px auto; */
        /* border: 2px solid green; */
    }
    .div-img{
    /* border: 2px solid red; */
    display: flex;
    justify-content: flex-start;
    }
    .header{
    width: 100%;
    display: flex;
    justify-content: space-between;
    margin-left: 10px;
    margin-right: 10px;
    }
</style>
</head>
<body>
    <!-- <h2>Login Successful!</h2>
    <p>Welcome to Exam App.</p> -->
    <div class="header">
    <div class="div-img">
    <img src="${pageContext.request.contextPath}/images/logo.png" alt="Logo" width="200" height="70">
    </div>
    <!--<form action="FetchServlet" method="get">
        <input type="hidden" name="email" value="<%= session.getAttribute("email") %>">
        <button type="submit" class="b1" onclick="window.location.href='profile.jsp'">Profile</button>
    </form>-->
	<form action="profile" method="get">
	    <input type="hidden" name="email" value="<%= session.getAttribute("userEmail") %>">
	    <button type="submit" class="b1" onclick="window.location.href='profile.jsp'">Profile</button>
	</form>

    </div>
    <div class="div1">
    <div class="div2">
    <h1>Dream big, work hard, and let</h1>
    <h1>this exam be your next</h1>
    <h1>milestone</h1>
    </div>
    </div>
    <div>
    <button type="button" class="letstart">
		<a href="${pageContext.request.contextPath}/student/examDetails" style="color: white; text-decoration: none;">Let's Start</a>
        <!--Let's Start-->
    </button>
    <button type="button" class="admin1">
        <!--Admin-->
		<a href="${pageContext.request.contextPath}/student/admin1">Admin</a>
    </button>
	
	
    </div>
</body>
</html>
