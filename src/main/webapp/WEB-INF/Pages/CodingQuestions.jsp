<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Add Coding Questions</title>
<style>
body {
    width: 100%;
}
.add-header {
    width: fit-content;
}
.text {
    width: 98.7%;
}
.question-box {
    width: 75.3%;
    height: 87px;
}
.button1 {
    width: 75%;
    margin-top: 20px;
    display: flex;
    justify-content: end;
}
.save-btn {
    padding: 10px;
    background: #058C17;
    color: white;
    border-radius: 5px;
    border: none;
    cursor: pointer;
}
.ques {
    font-weight: 600;
    font-size: 18px;
}
.select{
padding-top: 5px;
padding-bottom: 5px;
outline: none;
}
.dropdown{
	width: 75%;
	display: flex;
	justify-content: end;
}
</style>
</head>
<body>
<div style="width: 90%">

    <div class="add-header">
        <div class="h1" style="font-weight: 600; font-size: 27px;">Add Coding Questions</div>
    </div>

    <form id="questionForm"  action="${pageContext.request.contextPath}/student/saveQuestions" method="post">

        <div class="text">
			<div class="dropdown">
				<select id="languageName" name="languageName" required class="select">
				  <option value="" disabled selected>Select Coding Language</option>
				</select>
			</div>

            <div class="text1">
                <p class="ques">Easy Level</p>
                <textarea class="question-box" name="easyQuestion" placeholder="Enter Your Question" required></textarea>
            </div>

            <div class="text1">
                <p class="ques">Medium Level</p>
                <textarea class="question-box" name="mediumQuestion" placeholder="Enter Your Question" required></textarea>
            </div>

            <div class="text1">
                <p class="ques">Hard Level</p>
                <textarea class="question-box" name="hardQuestion" placeholder="Enter Your Question" required></textarea>
            </div>

        </div>

        <div class="button1">
            <button type="submit" class="save-btn">Save Question</button>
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
	
	
	document.getElementById("questionForm").addEventListener("submit", function (e) {
	    const confirmation = confirm("Do you want to post the data?");
	    if (!confirmation) {
	        e.preventDefault();
	    }
	});
 
 
</script>
</body>
</html>








<!--<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <style>
   
    .add-header {
     margin-left:18%;
    }
     .hh {
      margin-left: 215px;
    }
      .ques {
      font-weight: bold;
        font-family: "Roboto", sans-serif;  
    }
     .question-box {
      width: 696px;
      height: 90px;
      box-shadow: 1px 1px 10px 0px #00000040;
       font-family: "Roboto", sans-serif;
      border: none;
      border-radius: 5px;
      margin-top: 10px;
      padding: 15px;
      font-size: 16px;
      resize: none;
      outline: none;
      box-sizing: border-box;
    }
    .h1{
     font-family: "Roboto", sans-serif;  
      font-size: 130%;
    }
     .save{
        margin-left: 70%;
    }
      .save-btn {
      background: #28a745;
      color: white;
      font-weight: bold;
      border: none;
      padding: 10px 16px;
      border-radius: 5px;
      margin: 20px 215px;
      cursor: pointer;
        margin-left: 66%;
    }
    textarea::placeholder{
      font-size: 60%;
    }
      .terms{
    text-align: center;
    font-family: "Roboto", sans-serif;
    padding-top: 3%;
    font-size: 60%;
}
    </style>
</head>
<body>
    <div class="main-box">
    <div class="add-header">
      <h1 class="h1">Add Coding Questions</h1>
    </div>
      <div class="hh">
      <p class="ques">Easy Level</p>
      <textarea class="question-box" placeholder="Enter Your Question"></textarea>
        <p class="ques">Medium Level</p>
      <textarea class="question-box" placeholder="Enter Your Question"></textarea>
        <p class="ques">Hard Level</p>
      <textarea class="question-box" placeholder="Enter Your Question"></textarea>
      </div>
     
     <div class = "save">
    <button class="save-btn">Save Question</button>
    </div>
    </div>
 
      <div class = "terms">
        By logging in, you agree to our Privacy Policy & Terms of Use
    </div>
   
 
</body>
</html>-->