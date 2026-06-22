<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Add MCQs</title>
  <style>
    body {
      font-family: "Roboto", sans-serif;
    }
    .add-header {
      margin-left: 18%;
    }
    .h1 {
      font-size: 22px;
      font-weight: bold;
    }
    .ques {
      font-weight: bold;
    }
    .question-box {
      width: 65%;
      height: 150px;
      box-shadow: 1px 1px 10px 0px #00000040;
      border: none;
      border-radius: 5px;
      margin-top: 10px;
      padding: 15px;
      font-size: 16px;
      resize: none;
      outline: none;
      box-sizing: border-box;
    }
    .side {
      display: flex;
      flex-direction: row;
      justify-content: space-between;
      align-items: center;
      width: 65%;
    }
    .op {
      font-weight: bold;
    }
    .add-q {
      background: #2176bb;
      color: #fff;
      border: none;
      padding: 7px 14px;
      border-radius: 5px;
      font-size: 13px;
      font-weight: bold;
      cursor: pointer;
    }
    .option-container {
      margin-top: 10px;
      width: 65%;
    }
    .option-box {
      width: 100%;
      padding-top: 15px;
      padding-bottom: 15px;
      margin-bottom: 12px;
      box-shadow: 1px 1px 10px 0px #00000040;
      border: none;
      border-radius: 5px;
      font-size: 14px;
      outline: none;
      box-sizing: border-box;
      padding-left: 10px;
    }
    .save-btn {
      background: #28a745;
      color: white;
      font-weight: bold;
      border: none;
      border-radius: 5px;
      cursor: pointer;
      width: fit-content;
      padding: 10px;
    }
    .save {
      width: 65%;
      display: flex;
      justify-content: end;
      margin-top: 10px;
    }
    .dropdown {
      width: 65%;
      display: flex;
      justify-content: end;
      margin-top: 10px;
    }
    .select {
      padding-top: 7px;
      padding-bottom: 7px;
      outline: none;
      width: 200px;
    }
  </style>
</head>
<body>
  <div class="main-box">
    <div class="add-header">
      <h1 class="h1">Add MCQ'S</h1>
    </div>

    <form id="mcqform" action="saveMcq" method="post">
      <div class="dropdown">
        <select id="languageName" name="languageName" required class="select">
          <option value="" disabled selected>Select Coding Language</option>
        </select>
      </div>
      <div class="hh">
        <p class="ques">Question 1</p>
        <textarea class="question-box" name="question" placeholder="Enter Your Question" required></textarea>
      </div>

      <div class="side">
        <div class="s1">
          <p class="op">Options</p>
        </div>
        <div class="s2">
          <button type="button" class="add-q" id="add-option-btn">+Add Option</button>
        </div>
      </div>

      <div class="option-container" id="options-container">
        <!-- Default 4 options with static labels -->
        <input type="text" name="optionText" placeholder="Enter Your Option" class="option-box" required data-label="a." value="a.">
        <input type="text" name="optionText" placeholder="Enter Your Option" class="option-box" required data-label="b." value="b.">
        <input type="text" name="optionText" placeholder="Enter Your Option" class="option-box" required data-label="c." value="c.">
        <input type="text" name="optionText" placeholder="Enter Your Option" class="option-box" required data-label="d." value="d.">
      </div>

      <!-- Correct Option dropdown -->
      <div class="dropdown">
        <select id="correctOption" name="correctOption" required class="select">
          <option value="" disabled selected>Select Correct Option</option>
          <option value="a">a</option>
          <option value="b">b</option>
          <option value="c">c</option>
          <option value="d">d</option>
        </select>
      </div>

      <div class="save">
        <button type="submit" class="save-btn">Save Question</button>
      </div>
    </form>
  </div>

  <script>
    document.addEventListener('DOMContentLoaded', () => {
      const addOptionBtn = document.getElementById('add-option-btn');
      const optionsContainer = document.getElementById('options-container');
      const correctOptionSelect = document.getElementById('correctOption');

      // Function to update correctOption dropdown based on number of options
      function updateCorrectOptions() {
        const optionCount = optionsContainer.getElementsByTagName('input').length;
        correctOptionSelect.innerHTML = '<option value="" disabled selected>Select Correct Option</option>';
        for (let i = 0; i < optionCount; i++) {
          const label = String.fromCharCode(97 + i); // a, b, c, d, e, ...
          const option = document.createElement('option');
          option.value = label;
          option.textContent = label;
          correctOptionSelect.appendChild(option);
        }
      }

      // Initialize with 4 options and static labels
      let optionCount = 4;
      const options = optionsContainer.getElementsByTagName('input');
      for (let i = 0; i < optionCount; i++) {
        options[i].value = String.fromCharCode(97 + i) + '.'; // a., b., c., d.
        options[i].setAttribute('data-label', String.fromCharCode(97 + i) + '.');
      }
      updateCorrectOptions(); // Initialize dropdown with 4 options

      // Add new option with next letter label and update dropdown
      addOptionBtn.addEventListener('click', () => {
        if (optionCount < 26) { // Limit to 26 options (a-z)
          const newOptionInput = document.createElement('input');
          newOptionInput.type = 'text';
          newOptionInput.name = 'optionText';
          newOptionInput.placeholder = 'Enter Your Option';
          newOptionInput.classList.add('option-box');
          newOptionInput.required = true;
          newOptionInput.setAttribute('data-label', String.fromCharCode(97 + optionCount) + '.');
          newOptionInput.value = String.fromCharCode(97 + optionCount) + '.';
          optionsContainer.appendChild(newOptionInput);
          optionCount++;
          updateCorrectOptions(); // Update dropdown after adding option
        }
      });

      // Fetch languages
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

      // Confirmation on submit
      document.getElementById("mcqform").addEventListener("submit", function (e) {
        const confirmation = confirm("Do you want to post the data?");
        if (!confirmation) {
          e.preventDefault();
        }
      });

      // Handle input to keep labels static
      const optionInputs = optionsContainer.getElementsByTagName('input');
      for (let input of optionInputs) {
        input.addEventListener('input', function() {
          if (!this.value.startsWith(this.getAttribute('data-label'))) {
            this.value = this.getAttribute('data-label') + this.value;
          }
        });
      }
    });
  </script>
</body>
</html>