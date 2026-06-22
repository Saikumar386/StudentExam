<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<style>
.div1{
width: 20%;
  padding-top: 7px;
  padding-bottom: 7px;
  display: flex;
  justify-content: center;
  align-items: center;
  gap: 10px;
  border-radius: 5px;
   justify-content: space-evenly;
  }
</style>
 
<body>
<div style="height: 630px;">
<h2 style="color:black; padding-left: 15px">Candidate Analytics</h2>
 
<!-- Summary Cards -->
<!-- first div start -->
<div style="display: flex; justify-content: space-between; padding-left: 17px; padding-right: 37px">
  <div class="div1" style="background: #2178BD; color: white;">
   <div style="width: 50px; height: 50px;">
    <img src="${pageContext.request.contextPath}/images/total_registration.png" alt="Logo" style="height: full; width: full">
     </div> <div style="text-align: center;">
      <p>Total Registered</p>
      <!--<p>90</p>-->
	  <p id="totalRegistered"></p>
      </div>
      
       </div>
        <div class="div1" style="background: #058C17; color: white;">
        <div style="width: 50px; height: 50px;">
         <img src="${pageContext.request.contextPath}/images/exam_pass.png" alt="Logo" style="height: full; width: full">
          </div>
           <div style="text-align: center;">
            <p>Exam Passed</p>
             <p>45</p>
              </div>
               </div>
               <div class="div1" style="background: #FC0A0A; color: white;">
                <div style="width: 50px; height: 50px;">
                 <img src="${pageContext.request.contextPath}/images/exam_fail.png" alt="Logo" style="height: full; width: full">
                  </div> <div style="text-align: center;">
                   <p>Exam Failed</p>
                    <p>45</p>
                     </div>
                      </div>
                      
                       <div class="div1" style="background: #FFEA08; color: black;">
                        <div style="width: 50px; height: 50px;">
                         <img src="${pageContext.request.contextPath}/images/programming.png" alt="Logo" style="height: full; width: full">
                          </div> <div style="text-align: center;">
                           <p>Programming <br> Languages</p>
                            <p id="count"></p>
                             </div>
                              </div>
                               </div> <!-- first div end -->
 
<div class="analytics-container" style="display:flex; gap:20px; justify-content:space-between;">
    <!-- Left Column -->
    <div class="card-inner" style="background:white; padding:20px; border-radius:8px; width:48%;">
        <h3 style="color:black;">Most Preferred Exam</h3>
        <canvas id="examChart" style="width:100%; height:300px;"></canvas>
    </div>
 
    <!-- Right Column -->
    <div class="card-inner" style="background:white; padding:20px; border-radius:8px; width:48%;">
        <div style="display:flex; gap:10px;">
            <div style="width:50%">
                <h3 style="color:black;">Gender</h3>
                <canvas id="genderChart" style="width:100%; height:150px;"></canvas>
                <div style="display:flex; justify-content:space-around; margin-top:10px;">
                    <div style="background:#f2f2f2; padding:5px 10px; border-radius:5px; text-align:center;">
                        <p style="color: black">Highest Score</p>
                        <p style="color:green;">25/30 &#9650;</p>
                    </div>
                    <div style="background:#f2f2f2; padding:5px 10px; border-radius:5px; text-align:center;">
                        <p style="color: black">Lowest Score</p>
                        <p style="color:red;">03/30 &#9660;</p>
                    </div>
                </div>
            </div>
 
            <div style="width:50%">
                <h3 style="color:black;">Candidates</h3>
                <canvas id="candidateTypeChart" style="width:100%; height:150px;"></canvas>
            </div>
        </div>
    </div>
    
</div>
 
 
<div style="border: 2px solid gray; width: 95%; margin: auto; box-shadow: 0 4px 10px rgba(0,0,0,0.3)">
<h3 style="color: black; width: fit-content; margin-left: 2.5%">Recent Candidate Details</h3>
<div style="padding:20px; display:flex; flex-direction:column; align-items:center; margin: auto">
  <div style="width:98.3%; height:500px; overflow:auto;">
    <table id="dataTable" style="border-collapse:separate; border-spacing:0 8px; min-width:1900px;">
      <thead style="background:#1E2D2B; color:white; font-size:13px; height: 49px">
        <tr>
          <th style="width:30px; text-align:center; padding:4px;">SL</th>
          <th style="width:200px; text-align:center; padding:4px;">Full Name</th>
          <th style="width:90px; text-align:center; padding:4px;">Gender</th>
          <th style="width:180px; text-align:center; padding:4px;">Contact Number</th>
          <th style="width:230px; text-align:center; padding:4px;">Location</th>
          <th style="width:170px; text-align:center; padding:4px;">Coding Language</th>
          <th style="width:190px; text-align:center; padding:4px;">Course</th>
          <th style="width:230px; text-align:center; padding:4px;">Specialization</th>
          <th style="width:90px; text-align:center; padding:4px;">Marks</th>
          <th style="width:100px; text-align:center; padding:4px;">Status</th>
        </tr>
      </thead>
      <tbody>
        <!-- <tr style="background:white; box-shadow:0px 2px 4px rgba(0,0,0,0.1);" onmouseover="this.style.background='#f1f1f1'" onmouseout="this.style.background='white'">
          <td style="width:30px; text-align:center; padding:4px;">1</td>
          <td style="width:200px; text-align:center; padding:4px;"></td>
          <td style="width:90px; text-align:center; padding:4px;">Male</td>
          <td style="width:180px; text-align:center; padding:4px;">+91 8919382928</td>
          <td style="width:230px; text-align:center; padding:4px;">Anaparthi</td>
          <td style="width:170px; text-align:center; padding:4px;">React</td>
          <td style="width:190px; text-align:center; padding:4px;">B.Tech</td>
          <td style="width:230px; text-align:center; padding:4px;">Mechanical Engineering</td>
          <td style="width:90px; text-align:center; padding:4px;">78</td>
          <td style="width:100px; text-align:center; padding:4px;">Pass</td>
        </tr> -->
      </tbody>
    </table>
  </div>
  <div class="pagination" id="pagination"></div>
</div>
</div>
 
<script>
	
	// Fetch total registered students
	        fetch('/student/students')
	            .then(response => response.json())
	            .then(data => {
	                document.getElementById('totalRegistered').textContent = data.totalRegistered;
	            })
	            .catch(error => {
	                console.error('Error fetching total registered students:', error);
	                document.getElementById('totalRegistered').textContent = 'Error';
	            });
				
				fetch('/student/languageCount')
				        .then(response => response.json())
				        .then(data => {
				            document.getElementById('count').textContent = data.count;
				        })
				        .catch(error => {
				            console.error('Error fetching total programming language:', error);
				            document.getElementById('count').textContent = 'Error';
				        });
	
	
const examCtx = document.getElementById('examChart').getContext('2d');
new Chart(examCtx, {
    type: 'bar',
    data: {
        labels: ['Python', 'Java', 'PHP', 'React JS', 'JavaScript', 'Others'],
        datasets: [{
            label: 'Candidates',
            data: [75, 55, 65, 55, 83, 72],
            backgroundColor: ['#FF0000','#00BFFF','#4169E1','#32CD32','#FF8C00','#000000']
        }]
    },
    options: { responsive: true, plugins: { legend: { display: false } } }
});
 
const genderCtx = document.getElementById('genderChart').getContext('2d');
new Chart(genderCtx, {
    type: 'pie',
    data: {
        labels: ['Male','Female','Others'],
        datasets: [{ data: [45,45,10], backgroundColor: ['#FFA500','#FFFF00','#1E90FF'] }]
    },
    options: { responsive: true, plugins: { legend: { position: 'bottom' } } }
});
 
const candidateCtx = document.getElementById('candidateTypeChart').getContext('2d');
new Chart(candidateCtx, {
    type: 'bar',
    data: {
        labels: ['Students','Freshers','Experienced'],
        datasets: [{ label: 'Candidates', data: [155,190,160], backgroundColor: ['#0000FF','#FF0000','#00FF00'] }]
    },
    options: { responsive: true, plugins: { legend: { display: false } } }
});
</script>
</div>
</body>
 