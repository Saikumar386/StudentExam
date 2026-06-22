<!--<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Exam Result</title>
</head>
<body>
<h2>${languageName} Exam Result</h2>
<p>Total Marks: ${marks}</p>
<a href="${pageContext.request.contextPath}/student/examScreen/mcq?languageName=${languageName}">Take Exam Again</a>
</body>
</html>



-->
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- MCQ Marks -->
<c:set var="mcqMarksRaw" value="${not empty marks ? marks : (not empty param.marks ? param.marks : 0)}" />
<c:set var="mcqMarks" value="${mcqMarksRaw + 0}" />

<!-- Coding Marks (static) -->
<c:set var="codingMarks" value="0" />

<!-- Total Marks -->
<!--<c:set var="totalMarks" value="${not empty totalMarks ? totalMarks : 3}" />-->
<c:set var="totalMarks" value="${not empty totalMarks ? totalMarks : param.totalMarks}" />

<!-- Score calculation as percentage -->
<c:set var="score" value="${(mcqMarks + codingMarks) * 100 / totalMarks}" />

<!-- Pass/Fail logic -->
<c:choose>
  <c:when test="${score >= 50}">
    <c:set var="status" value="Pass"/>
  </c:when>
  <c:otherwise>
    <c:set var="status" value="Fail"/>
  </c:otherwise>
</c:choose>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>${languageName} Exam Result</title>
<style>
  @import url('https://fonts.googleapis.com/css2?family=Roboto:ital,wght@0,100..900;1,100..900&display=swap');

  .python{
    font-family: "Roboto", sans-serif;
    font-size: 170%;
  }
  .head{
    display: flex;
    justify-content: center;
  }
  .container{
    width:70%;
    height:400px;
    margin-left: 18%;
    margin-top:7%;
  }
  .res{
    font-family:  "Roboto", sans-serif;
    font-size: 150%;
  }
  .container-1{
    display: flex;
    flex-direction: row;
    gap:10%;
  }
  .text{
    font-family:  "Roboto", sans-serif;
    font-weight: bold;
  }
  .container-2{
    padding-top:4.5%;
  }
  .btn{
    padding-top:6.9%;
  }
  .review{
    width:12%;
    padding:0.6%;
    background-color: rgba(13, 157, 83, 1);
    color:rgba(255, 255, 255, 1);
    font-family:  "Roboto", sans-serif;
    font-weight: bold;
    border-width: 0;
  }
</style>
</head>
<body>
  <header class="head">
    <h1 class="python">${languageName} Exam Result</h1>
  </header>

  <div class="container">
    <h1 class="res">Results</h1>
    <form action="online" method="post">
      <div class="container-1">
        <div>
          <p class="text">Score</p>
          <p class="text">${score}</p>
        </div>
        <div>
          <p class="text">MCQ'S</p>
          <p>${mcqMarks}/${totalMarks}</p>
        </div>
        <div>
          <p class="text">Coding</p>
          <p class="text">${codingMarks}</p>
        </div>
        <div>
          <p class="text">Language</p>
          <p class="text">${languageName}</p>
        </div>
      </div>

      <div class="container-2">
        <p class="text">
          Status: 
          <span style="${status == 'Pass' ? 'color:green;font-weight:bold;' : 'color:red;font-weight:bold;'}">
            ${status}
          </span>
        </p>
      </div>

      <div class="btn">
		<button class="review">
			  	        <!--Admin-->
			  			<a href="${pageContext.request.contextPath}/student/rating">Submit</a>
			  	    </button>
      </div>
    </form>
  </div>
</body>
</html>
