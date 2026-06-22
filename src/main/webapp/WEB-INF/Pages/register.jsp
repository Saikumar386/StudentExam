<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Registration</title>
<style>
	body{
		height: 97vh;
	}
    .parent {
        font-family: Arial, sans-serif;
        /*background: #f4f6f9;*/
        display: flex;
        justify-content: center;
        align-items: center;
        /*height: 100vh;*/
        margin: 0;
    }

    .form-container {
		margin-top: 10px;
        background: #ffffff;
		padding-left: 30px;
		padding-right: 30px;
		padding-bottom: 5px;
		padding-top: 5px;
        border-radius: 12px;
        box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
        width: 50%;
        text-align: center;
		/*height: 81vh;*/
    }

    h2 {
        text-align: center;
        color: #333;
        margin-bottom: 19px;
    }

    .regForm {
        display: flex;
        flex-wrap: wrap;
        gap: 3px; 
        justify-content: space-between;
    }

    .form-group {
        width: 45%;
        display: flex;
        flex-direction: column;
        margin-bottom: 11px;
    }

    .form-group label {
        font-weight: bold;
        color: #555;
        margin-bottom: 5px;
        text-align: left;
    }

    .form-group input,
    .form-group select {
        padding: 7px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 14px;
        box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }

    .form-actions {
        width: 100%;
        display: flex;
        justify-content: center;
        margin-top: 11px;
		margin-bottom: 5px;
    }

    .form-actions input[type="submit"] {
        background: #007bff;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
        /*padding: 10px 25px;*/
		padding-left: 25px;
		padding-right: 25px;
		padding-top: 8px;
		padding-bottom: 8px;
    }

    .form-actions input[type="submit"]:hover {
        background: #0056b3;
    }

    @media (max-width: 600px) {
        .form-group { width: 100%; }
    }
	.div-img{
	    display: flex;
	    justify-content: flex-start;
	}
</style>
</head>
<body>
	<div class="div-img">
	    <img src="${pageContext.request.contextPath}/images/logo.png" alt="Logo" width="200" height="70" style="">
	    </div>
<div class="parent">
	
	<div class="form-container">
	    <h2>Student Registration</h2>

	    <form class="regForm" id="registerform" action="${pageContext.request.contextPath}/student/register" method="post">
	        <div class="form-group">
	            <label>Full Name:</label>
	            <input type="text" name="name" required>
	        </div>

	        <div class="form-group">
	            <label>Role:</label>
	            <select id="role" name="role" required>
	                <option value="" disabled selected>Select Role</option>
	            </select>
	        </div>

	        <div class="form-group">
	            <label>Mobile Number:</label>
	            <input type="tel" name="phone" required>
	        </div>

	        <div class="form-group">
	            <label>Email:</label>
	            <input type="email" name="email" required>
	        </div>

	        <div class="form-group">
	            <label>Gender:</label>
	            <select name="gender" required>
	                <option value="" disabled selected>Select Gender</option>
	                <option value="Male">Male</option>
	                <option value="Female">Female</option>
	            </select>
	        </div>

	        <div class="form-group">
	            <label>Course:</label>
	            <select id="course" name="course" required>
	                <option value="" disabled selected>Select Course</option>
	            </select>
	        </div>

	        <div class="form-group">
	            <label>Specialization:</label>
	            <select id="specialization" name="specialization" required>
	                <option value="" disabled selected>Select Specialization</option>
	            </select>
	        </div>

	       <!-- <div class="form-group">
	            <label>Passout Year:</label>
	            <select id="passedout" name="passedout" required>
	                <option value="" disabled selected>Select Year</option>
	            </select>
	        </div>-->
			<div class="form-group">
			                <label>Passout Year:</label>
			                <select id="passedout" name="passedout" required>
			                    <option value="" disabled selected>Select Year</option>
			                </select>
			            </div>

	        <div class="form-group">
	            <label>College Name:</label>
	            <input type="text" name="collegeName" required>
	        </div>

	        <div class="form-group">
	            <label>Experience:</label>
	            <select id="experience" name="experience" required>
	                <option value="" disabled selected>Select Experience</option>
	            </select>
	        </div>

	        <div class="form-group">
	            <label>City:</label>
	            <input type="text" name="city" required>
	        </div>

	        <div class="form-group">
	            <label>State:</label>
	            <input type="text" name="state" required>
	        </div>

	        <div class="form-group">
	            <label>Password:</label>
	            <input type="password" name="password" required>
	        </div>

	        <div class="form-actions">
	            <input type="submit" value="REGISTER">
	        </div>
	    </form>

	    <p style="margin-top:10px;">Already have an account?  <a href="${pageContext.request.contextPath}/student/login">Login</a></p>
	</div>
	
	
</div>

<!-- Separate scripts for each dropdown -->
<script>
window.addEventListener("DOMContentLoaded", () => {
    fetch("${pageContext.request.contextPath}/student/getRoles")
        .then(res => res.json())
        .then(data => {
            const roleSelect = document.getElementById("role");
            data.forEach(role => {
                const opt = document.createElement("option");
                opt.value = role.role;
                opt.textContent = role.role;
                roleSelect.appendChild(opt);
            });
        });
});
</script>

<script>
window.addEventListener("DOMContentLoaded", () => {
    fetch("${pageContext.request.contextPath}/student/getCourses")
        .then(res => res.json())
        .then(data => {
            const courseSelect = document.getElementById("course");
            data.forEach(course => {
                const opt = document.createElement("option");
                opt.value = course.courseName;
                opt.textContent = course.courseName;
                courseSelect.appendChild(opt);
            });
        });
});
</script>

<script>
window.addEventListener("DOMContentLoaded", () => {
    fetch("${pageContext.request.contextPath}/student/getSpecializations")
        .then(res => res.json())
        .then(data => {
            const specSelect = document.getElementById("specialization");
            data.forEach(spec => {
                const opt = document.createElement("option");
                opt.value = spec.departmentName;
                opt.textContent = spec.departmentName;
                specSelect.appendChild(opt);
            });
        });
});
</script>

<script>
window.addEventListener("DOMContentLoaded", () => {
    fetch("${pageContext.request.contextPath}/student/getPassedout")
        .then(res => res.json())
        .then(data => {
            const yearSelect = document.getElementById("passedout");
            data.forEach(y => {
                const opt = document.createElement("option");
                opt.value = y.year;
                opt.textContent = y.year;
                yearSelect.appendChild(opt);
            });
        });
});
</script>

<script>
window.addEventListener("DOMContentLoaded", () => {
    fetch("${pageContext.request.contextPath}/student/getExperience")
        .then(res => res.json())
        .then(data => {
            const expSelect = document.getElementById("experience");
            data.forEach(e => {
                const opt = document.createElement("option");
                opt.value = e.experience;
                opt.textContent = e.experience;
                expSelect.appendChild(opt);
            });
        });
});


document.getElementById("registerform").addEventListener("submit", function (e) {
					    const confirmation = confirm("Do you want to register?");
					    if (!confirmation) {
					        e.preventDefault();
					    }
					});
</script>

</body>
</html>
