<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Employee</title>
<style>
   body {
       margin: 0;
       padding: 0;
       height: 100vh;
       font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
       background: linear-gradient(135deg, #43cea2, #185a9d);
       display: flex;
       align-items: center;
       justify-content: center;
   }
   .form-container {
       background: #ffffff;
       padding: 30px 40px;
       width: 380px;
       border-radius: 12px;
       box-shadow: 0 10px 25px rgba(0,0,0,0.2);
   }
   .form-container h1 {
       text-align: center;
       margin-bottom: 25px;
       color: #333;
   }
   label {
       display: block;
       margin-bottom: 6px;
       font-weight: 600;
       color: #444;
   }
   input[type="text"],
   input[type="number"] {
       width: 100%;
       padding: 10px;
       margin-bottom: 18px;
       border-radius: 6px;
       border: 1px solid #ccc;
       font-size: 14px;
       transition: 0.3s;
   }
   input:focus {
       outline: none;
       border-color: #43cea2;
       box-shadow: 0 0 5px rgba(67,206,162,0.5);
   }
   .submit-btn {
       width: 100%;
       padding: 12px;
       background: #43cea2;
       color: #fff;
       font-size: 16px;
       font-weight: bold;
       border: none;
       border-radius: 6px;
       cursor: pointer;
       transition: background 0.3s ease;
   }
   .submit-btn:hover {
       background: #38b89a;
   }
   .back-link {
       display: block;
       text-align: center;
       margin-top: 15px;
       text-decoration: none;
       color: #185a9d;
       font-weight: 600;
   }
   .back-link:hover {
       text-decoration: underline;
   }
</style>
</head>
<body>
<div class="form-container">
   <h1>Edit Employee</h1>
   <!-- IMPORTANT: Must match controller mapping -->
   <form action="updateEmployee" method="post">
       <input type="hidden" name="id" value="${employee.id}">
       <label>Name</label>
       <input type="text" name="name" value="${employee.name}" required>
       <label>Salary</label>
       <input type="number" name="salary" value="${employee.salary}" required>
       <label>Designation</label>
       <input type="text" name="designation" value="${employee.designation}" required>
       <input type="submit" value="Save Changes" class="submit-btn">
   </form>
   <a href="/" class="back-link"> Back to Employee List</a>
</div>
</body>
</html>


