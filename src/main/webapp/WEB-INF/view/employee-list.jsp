employee-list.jsp
—-----------------------
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<title>Employees List</title>
<style>
   body {
       margin: 0;
       padding: 30px;
       font-family: Arial, sans-serif;
       background: #f4f6f9;
   }
   .container {
       max-width: 1000px;
       margin: auto;
       background: #ffffff;
       padding: 25px;
       border-radius: 8px;
       box-shadow: 0 6px 15px rgba(0,0,0,0.1);
   }
   h1 {
       text-align: center;
       margin-bottom: 20px;
       color: #333;
   }
   .add-btn {
       display: inline-block;
       margin-bottom: 15px;
       padding: 8px 16px;
       background: #667eea;
       color: white;
       text-decoration: none;
       border-radius: 4px;
       font-weight: bold;
   }
   .add-btn:hover {
       background: #5a67d8;
   }
   /* ===== TABLE BACKGROUND & BORDERS ===== */
   table {
       width: 100%;
       border-collapse: separate;
       border-spacing: 0;
       background: #f9fafb;          /* table background */
       border: 2px solid #667eea;    /* table border color */
   }
   th, td {
       padding: 12px;
       border-right: 1px solid #c7d2fe;  /* column borders */
       border-bottom: 1px solid #c7d2fe; /* row borders */
   }
   th:last-child,
   td:last-child {
       border-right: none;
   }
   tr:last-child td {
       border-bottom: none;
   }
   /* ===== HEADER BACKGROUND ===== */
   th {
       background: #e0e7ff;
       color: #1e3a8a;
       font-weight: bold;
   }
   /* ===== EACH RECORD BACKGROUND ===== */
   tbody tr:nth-child(odd) {
       background: #f8fafc;   /* light gray */
   }
   tbody tr:nth-child(even) {
       background: #eef2ff;   /* light blue */
   }
   /* Hover effect */
   tbody tr:hover {
       background: #dbeafe;
   }
   /* ===== ACTION BUTTONS ===== */
   .action-btn {
       text-decoration: none;
       padding: 5px 10px;
       border-radius: 3px;
       font-size: 13px;
       font-weight: bold;
       margin-right: 5px;
       display: inline-block;
   }
   .edit-btn {
       background: #22c55e;
       color: white;
   }
   .edit-btn:hover {
       background: #16a34a;
   }
   .delete-btn {
       background: #ef4444;
       color: white;
   }
   .delete-btn:hover {
       background: #dc2626;
   }
   .empty {
       text-align: center;
       padding: 20px;
       color: #555;
       background: #f1f5f9;
   }
</style>
</head>
<body>
<div class="container">
   <h1>Employees List</h1>
   <a href="addEmployeeForm" class="add-btn">+ Add Employee</a>
   <table>
       <thead>
           <tr>
               <th>ID</th>
               <th>Name</th>
               <th>Salary</th>
               <th>Designation</th>
               <th>Actions</th>
           </tr>
       </thead>
       <tbody>
           <c:choose>
               <c:when test="${empty employees}">
                   <tr>
                       <td colspan="5" class="empty">No employees found</td>
                   </tr>
               </c:when>
               <c:otherwise>
                   <c:forEach items="${employees}" var="employee">
                       <tr>
                           <td>${employee.id}</td>
                           <td>${employee.name}</td>
                           <td>${employee.salary}</td>
                           <td>${employee.designation}</td>
                           <td>
                               <a href="editEmployeeForm?id=${employee.id}" class="action-btn edit-btn">Edit</a>
                               <a href="deleteEmployee?id=${employee.id}"
                                  class="action-btn delete-btn"
                                  onclick="return confirm('Delete this employee?')">
                                  Delete
                               </a>
                           </td>
                       </tr>
                   </c:forEach>
               </c:otherwise>
           </c:choose>
       </tbody>
   </table>
</div>
</body>
</html>

