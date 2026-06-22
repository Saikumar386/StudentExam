<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>
    <style>
		.div-img{
			    display: flex;
			    justify-content: flex-start;
			}
        .parent1 {
            font-family: Arial, sans-serif;
            /*background: #f4f6f9;*/
            display: flex;
            justify-content: center;
            align-items: center;
            height: 80vh;
			width: 99%;
        }
        .form-container {
            background: #fff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 0 8px rgba(0,0,0,0.1);
            width: 25%;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        label {
            font-weight: bold;
            display: block;
            margin: 10px 0 5px;
			padding-top: 10px;
        }
        input {
            width: 95%;
            padding: 8px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        button {
			width: 100%;
            background: #007bff;
            color: white;
            border: none;
            padding: 10px;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
			margin-top: 15px;
        }
        button:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>
	<div class="div-img">
		    <img src="${pageContext.request.contextPath}/images/logo.png" alt="Logo" width="200" height="70" style="">
		    </div>
	<div class="parent1">
		<div class="form-container">
		        <h2>Login</h2>

		        <c:if test="${not empty error}">
		            <p style="color:red; text-align:center;">${error}</p>
		        </c:if>

		        <form id="loginform" action="login" method="post">
		            <label for="email">Email</label>
		            <input type="email" id="email" name="email" placeholder="Enter your email" required>

		            <label for="pwd">Password</label>
		            <input type="password" id="pwd" name="pwd" placeholder="Enter your password" required>

		            <button type="submit">Login</button>
		        </form>

		        <a href="${pageContext.request.contextPath}/student/forgetPassword" style="display:block; text-align:center; margin-top:19px; padding-bottom: 25px">
		            Forgot Password?
		        </a>
		    </div>
	</div>
	<script>
		document.getElementById("loginform").addEventListener("submit", function (e) {
							    const confirmation = confirm("Do you want to login?");
							    if (!confirmation) {
							        e.preventDefault();
							    }
							});
	</script>
</body>
</html>

