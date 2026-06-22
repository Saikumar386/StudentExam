<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<style>
.menu li {
  margin-bottom: 25px;
}
 
.menu li button {
  display: inline-block;
  text-decoration: none;
color: white;
  padding: 1px;
  font-size: 14.5px;
  border: none;
  background: #2178BD;
  /* border: 2px solid transparent; */
  transition: 0.3s;
}
 
.menu li button:hover {
  background: red;
  color: white;
  padding: 7px;
  border: none;
  border-radius: 5px;
}
</style>
<ul class="menu" style="list-style:none; padding:0; margin:0; text-align: center">
<li style="margin-bottom:25px;"><button style="text-decoration:none; color: white" onclick="window.location.href='${pageContext.request.contextPath}/student/dashboard'">Dashboard</button></li>
    <li style="margin-bottom:25px;"><button style="text-decoration:none; color: white" onclick="window.location.href='${pageContext.request.contextPath}/student/manageExam'">Manage Exams</button></li>
    <li style="margin-bottom:25px;"><button style="text-decoration:none; color: white" onclick="window.location.href='${pageContext.request.contextPath}/student/manageCandidates'">Manage Candidates</button></li>
    <li style="margin-bottom:25px;"><button style="text-decoration:none; color: white" onclick="window.location.href='${pageContext.request.contextPath}/student/candidatesPerformance'">Candidates Performance</button></li>
    <li style="margin-bottom:25px;"><button style="text-decoration:none; color: white" onclick="window.location.href='${pageContext.request.contextPath}/student/feedbackReports'">Feeback Reports</button></li>
	<!--<li style="margin-bottom:25px;"><button style="text-decoration:none; color: white" onclick="window.location.href='${pageContext.request.contextPath}/student/ExamList'">Exam List</button></li>-->
	<!--<li style="margin-bottom:25px;"><button style="text-decoration:none; color: white" onclick="window.location.href='${pageContext.request.contextPath}/student/codingQuestions'">Coding Question</button></li>-->
	<!--<li style="margin-bottom:25px;"><button style="text-decoration:none; color: white" onclick="window.location.href='${pageContext.request.contextPath}/student/mcqQuestions'">Mcq Question</button></li>-->
</ul>
 