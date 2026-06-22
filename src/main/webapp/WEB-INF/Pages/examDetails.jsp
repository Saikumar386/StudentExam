<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome</title>
<style>
/* your same CSS */
body {
    /* border: 2px solid red; */
}
.div-img{
    display: flex;
    justify-content: flex-start;
}
.div1{
    width: 70%;
    margin: auto;
}
.div2{
    width: 80%;
    display: flex;
    justify-content: space-between;
    padding-left: 5px;
    padding-right: 5px;
}
.div3{
    width: 97%;
}
.div3_1{
    width: 99%;
}
.div3_11 li {
  margin-bottom: 10px;
  line-height: 1.5;
}
.div4{
    width: 97%;
}
.div4_1{
    display: flex;
    gap: 2px;
}
.div4_11{
    color: #2178BD;
}
.div5{
    width: fit;
    padding-left: 19px;
    padding-right: 19px;
    padding-top: 7px;
    color: white;
    background: green;
    border: none;
    border-radius: 5px;
    padding-bottom: 7px;
}
button{
    cursor: pointer;
}
.select{
padding-top: 5px;
padding-bottom: 5px;
outline: none;
}
</style>
</head>
<body class="body">
 
<div class="div-img">
  <img src="${pageContext.request.contextPath}/images/logo.png" alt="Logo" width="200" height="70">
</div>
 
<div class="div1">
<h2>Exam Details</h2>
 
<form action="${pageContext.request.contextPath}/student/examScreen" method="get">
 
<div class="div2">
  <div class="div2_1">
    <h3>Exam Title</h3>
    <!-- <select id="languageName" name="languageName" required class="select">
      <option value="" disabled selected>Select Coding Language</option>
      <option value="Java">Java</option>
      <option value="Python">Python</option>
      <option value="React">React</option>
      <option value="Javascript">Javascript</option>
    </select> -->
    <select id="languageName" name="languageName" required class="select">
  <option value="" disabled selected>Select Coding Language</option>
</select>
  </div>
  <div class="div2_1">
    <h3>Exam Duration</h3>
    <p>30 Mins</p>
  </div>
  <div class="div2_1">
    <h3>MCQ's</h3>
    <p>20</p>
  </div>
  <div class="div2_1">
    <h3>Coding Questions</h3>
    <p>3</p>
  </div>
</div>
 
<div class="div3">
  <h4>Exam Instructions</h4>
  <div class="div3_1">
    <ol class="div3_11">
      <li>Language: The exam must be completed in English.</li>
      <li>Device Usage: Mobile phones, tablets, or any other electronic devices are strictly prohibited during the exam.</li>
      <li>Tab Switching: Do not switch between tabs or open any other applications. Switching tabs will be monitored and may result in disqualification.</li>
      <li>Timer: The timer will run continuously from the start of the exam. Ensure you manage your time accordingly.</li>
      <li>Coding Questions: For coding questions, write your code in the provided editor. Any unauthorized code-sharing or copying is not permitted.</li>
      <li>Multiple-Choice Questions (MCQs): Answer the MCQs based on your knowledge. Once you submit, you cannot go back to change your answers.</li>
      <li>Submission: Ensure that you click "Submit" once you have completed the exam. No changes will be allowed after submission.</li>
      <li>Technical Issues: In case of technical issues, contact support immediately through the designated channels.</li>
    </ol>
  </div>
</div>
 
<div class="div4">
  <div class="div4_1">
    <input type="checkbox" id="terms" required>
    <p>I accept and agree to the <span class="div4_11">Terms of Use</span></p>
  </div>
</div>
 
<div>
  <button type="submit" class="div5">Start Exam</button>
</div>
 
</form>
 
</div>
<script>
//Fetch Language Name
fetch("<%=request.getContextPath()%>/student/getLanguage")
    .then(res => res.json())
    .then(data => {
        const languageSelect = document.getElementById("languageName");
 
        data.forEach(item => {
            const opt = document.createElement("option");
            opt.value = item.languageName;
            opt.textContent = item.languageName;
            languageSelect.appendChild(opt);
        });
    })
    .catch(err => console.error("Error fetching languages:", err));
 
 
</script>
</body>
</html>
 
 