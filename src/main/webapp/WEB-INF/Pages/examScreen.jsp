<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>${languageName} Online Exam</title>
<style>
/* Buttons */
.coding { padding: 13px 30px; color: white; border: none; background-color: #90E9BB; border-radius: 5px; font-size: 15px; cursor: pointer; }
.div1 { border: none; border-radius: 5px; cursor: pointer; }
/* Question IDs */
.question-id { margin: 5px; display:inline-block; width:30px; height:30px; border:1px solid black; text-align:center; line-height:30px; cursor:pointer; border-radius:100%; background-color:#D9D9D9; }
.question-id.answered { background-color: green; color:white; }
/* Layout */
.mcq-question { margin-bottom:15px; padding-bottom:10px; display:none; border-bottom:1px solid #ccc; padding:10px; }
ul { list-style:none; padding-left:0; }
</style>
</head>
<body>

<!-- Header -->
<div style="text-align:center;">
  <img src="${pageContext.request.contextPath}/images/logo.png" alt="Logo" width="200" height="70">
  <h2>${languageName} Online Exam</h2>
</div>

<!-- MCQ & Coding Buttons -->
<div style="display:flex; width:40%; justify-content:space-around; margin:auto; margin-bottom:20px;">
  <form action="${pageContext.request.contextPath}/student/examScreen/mcq" method="get">
    <input type="hidden" name="languageName" value="${languageName}">
    <button type="submit" style="padding:10px 20px; background:#2FADE4; color:white; border-radius:5px;">MCQ</button>
  </form>
  <form action="${pageContext.request.contextPath}/student/examScreen/coding" method="get">
    <input type="hidden" name="languageName" value="${languageName}">
    <button type="submit" style="padding:10px 20px; background:#2FADE4; color:white; border-radius:5px;">Coding</button>
  </form>
</div>

<!-- MCQ Section -->
<c:if test="${not empty mcq}">
<div style="display:flex; width:90%; margin:auto; justify-content:space-between;">

  <!-- Questions Column -->
  <div style="width:65%;">
    <h3>MCQ Questions</h3>
    <input type="hidden" id="email" value="${sessionScope.userEmail}">
    <input type="hidden" id="languageName" value="${languageName}">

    <c:forEach var="q" items="${mcq}">
      <div class="mcq-question" id="question-${q.id}">
        <p><strong>Q${q.id}:</strong> ${q.question}</p>
        <ul>
          <c:forEach var="opt" items="${fn:split(q.optionText, ',')}">
            <li>
              <input type="radio" name="answer-${q.id}" value="${fn:substring(opt.trim(), 0, 1)}" onclick="markAnswered(${q.id})">
              <label>${opt.trim()}</label>
            </li>
          </c:forEach>
        </ul>
        <div style="display:flex; justify-content:space-between; width:60%; margin-top:10px;">
          <button class="div1" onclick="showPrevious(${q.id}); return false;" style="background:#1E6C8D; color:white;">Previous</button>
          <button class="div1" onclick="saveAndNext(${q.id}); return false;" style="background:#00BB19; color:white;">Save & Next</button>
        </div>
      </div>
    </c:forEach>

    <div style="margin-top:20px;">
      <button type="button" onclick="submitAll()" style="padding:10px 20px; background:#FC0A0A; color:white;">Submit All</button>
    </div>
  </div>

  <!-- Question IDs Column -->
  <div style="width:30%; text-align:center;">
    <c:forEach var="q" items="${mcq}">
      <div class="question-id" id="qid-${q.id}" onclick="showMCQ(${q.id})">${q.id}</div>
    </c:forEach>
  </div>

</div>
</c:if>

<!-- Coding Questions Section -->
<c:if test="${not empty questions}">
<div style="width:40%; margin:auto; display:flex; justify-content:space-evenly; margin-bottom:15px;">
  <button class="coding" onclick="showCoding('easy')">Easy</button>
  <button class="coding" onclick="showCoding('medium')">Medium</button>
  <button class="coding" onclick="showCoding('hard')">Hard</button>
</div>
<div style="width:90%; margin:auto;">
  <ul>
    <c:forEach var="q" items="${questions}">
      <li class="easy-question" style="display:none;">${q.easyQuestion}</li>
      <li class="medium-question" style="display:none;">${q.mediumQuestion}</li>
      <li class="hard-question" style="display:none;">${q.hardQuestion}</li>
    </c:forEach>
  </ul>
</div>
</c:if>

<script>
// MCQ Navigation
let questions = Array.from(document.querySelectorAll('.mcq-question'));
let currentIndex = 0;
if(questions.length>0) questions[0].style.display='block';

function showMCQ(id) {
  questions.forEach(q=>q.style.display='none');
  document.getElementById('question-'+id).style.display='block';
  currentIndex=questions.findIndex(q=>q.id==='question-'+id);
}

function saveAndNext(id){
  markAnswered(id);
  if(currentIndex<questions.length-1){
    questions[currentIndex].style.display='none';
    currentIndex++;
    questions[currentIndex].style.display='block';
  }
}

function showPrevious(id){
  if(currentIndex>0){
    questions[currentIndex].style.display='none';
    currentIndex--;
    questions[currentIndex].style.display='block';
  }
}

function markAnswered(id){
  let radios = document.querySelectorAll('#question-'+id+' input[type=radio]');
  let answered = Array.from(radios).some(r=>r.checked);
  if(answered) document.getElementById('qid-'+id).classList.add('answered');
}

// Submit All Answers as JSON
function submitAll() {
  // show confirm dialog
  if (!confirm("Are you sure you want to submit the MCQ answers?")) {
    return; // stop if user clicked Cancel
  }

  let allAnswers = [];
  questions.forEach(q => {
    let qid = q.id.split('-')[1];
    let radios = document.querySelectorAll('#question-' + qid + ' input[type=radio]');
    let selected = Array.from(radios).find(r => r.checked);
    allAnswers.push({ questionId: qid, answer: selected ? selected.value : " " });
  });

  fetch('${pageContext.request.contextPath}/student/saveAll?email=' + document.getElementById('email').value +
        '&languageName=' + document.getElementById('languageName').value, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(allAnswers)
  })
  .then(res => res.text())
  .then(data => {
    // no alert here, just redirect
    window.location.href = '${pageContext.request.contextPath}/student/result?email=' +
                           document.getElementById('email').value +
                           '&languageName=' + document.getElementById('languageName').value;
  });
}


// Coding Question Navigation
function showCoding(level){
  document.querySelectorAll('.easy-question, .medium-question, .hard-question').forEach(q=>q.style.display='none');
  document.querySelectorAll('.'+level+'-question').forEach(q=>q.style.display='list-item');
}
</script>

</body>
</html>
