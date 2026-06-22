<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
 
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Table</title>
<style>
  .pagination {
    margin-top: 15px;
    display: flex;
    justify-content: center;
    gap: 8px;
  }
  .pagination button {
    padding: 5px 10px;
    border: 1px solid #1E2D2B;
    background: #fff;
    color: #1E2D2B;
    cursor: pointer;
  }
  .pagination button.active {
    background: #1E2D2B;
    color: white;
  }
</style>
</head>
<body style="font-family: Arial, sans-serif;">
 
<div style="display: flex; justify-content: space-between; margin-top: 5px">
<div style="width:99%; margin: auto; font-size: 23px; padding-top: 10px; font-weight: 600;">Candidates Performance</div>
<div style="padding-top: 5px; padding-bottom: 5px; padding-left: 15px; padding-right: 15px; background: #2178BD; text-align: center; color: white; border-radius: 5px; display: flex; justify-content: center; align-items: center; margin-right: 20px">Download</div>
</div>
 
<div style="padding-top:20px; padding-right: 20px; display:flex; flex-direction:column; align-items:center;">
  <div style="width:100%; height:500px; overflow:auto;">
    <table id="dataTable" style="border-collapse:separate; border-spacing:0 8px; min-width:2100px;">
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
          <th style="width:150px; text-align:center; padding:4px;">Marks</th>
          <th style="width:150px; text-align:center; padding:4px;">Status</th>
          <th style="width:150px; text-align:center; padding:4px;">Download</th>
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
          <td style="width:150px; text-align:center; padding:4px;">78</td>
          <td style="width:150px; text-align:center; padding:4px;">Pass</td>
          <td style="width:150px; text-align:center; padding:4px;">Delete</td>
        </tr> -->
      </tbody>
    </table>
  </div>
  <div class="pagination" id="pagination"></div>
</div>
 
<script>
const rowsPerPage = 10;
const table = document.getElementById("dataTable");
const tbody = table.querySelector("tbody");
const rows = tbody.querySelectorAll("tr");
const totalPages = Math.ceil(rows.length / rowsPerPage);
const pagination = document.getElementById("pagination");
 
function showPage(page) {
  rows.forEach((row, index) => {
    row.style.display = (index >= (page-1)*rowsPerPage && index < page*rowsPerPage) ? "" : "none";
  });
  document.querySelectorAll(".pagination button").forEach(btn => btn.classList.remove("active"));
  document.getElementById("page" + page).classList.add("active");
}
 
for (let i = 1; i <= totalPages; i++) {
  const btn = document.createElement("button");
  btn.innerText = i;
  btn.id = "page" + i;
  btn.onclick = () => showPage(i);
  pagination.appendChild(btn);
}
 
if (totalPages > 0) showPage(1);
</script>
 
</body>
</html>
 
 
 