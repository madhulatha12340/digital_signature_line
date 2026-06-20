<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Student</title>
<style>
    /* Professional Purple Theme to match Home Page */
    body {
        font-family: 'Segoe UI', Arial, sans-serif;
     	 background-color: #A06CD5; 
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    .success-card {
        background-color: white;
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        text-align: center;
        width: 380px;
    }

    /* System Title */
    .system-title {
        color: #4B0082;
        font-size: 22px;
        font-weight: bold;
        margin-bottom: 5px;
        text-transform: uppercase;
    }

    /* Page Heading */
    h2 {
        color: #6a11cb;
        font-size: 22px;
        margin-bottom: 25px;
        font-weight: normal;
        border-bottom: 1px solid #eee;
        padding-bottom: 10px;
    }

    /* Main Success Message */
    h3 {
        color: #2e7d32; /* Success Green */
        font-size: 20px;
        margin-bottom: 30px;
    }

    .btn-container {
        display: flex;
        flex-direction: column;
        gap: 12px;
    }

    /* Styled Buttons instead of plain links */
    a {
        text-decoration: none;
        color: white;
        background-color: #4B0082;
        padding: 12px;
        border-radius: 8px;
        font-weight: bold;
        transition: all 0.3s ease;
    }

    a:hover {
        background-color: #6a11cb;
        transform: translateY(-2px);
    }

    .home-link {
        background-color: transparent;
        color: #4B0082;
        border: 2px solid #4B0082;
    }

    .home-link:hover {
        background-color: #f3e5f5;
        color: #6a11cb;
    }
</style>
</head>
<body style="text-align: center">

<center>
	<div class="success-card">
        <div class="system-title">Digital Signature Line</div>
        <h2>Update Job</h2>
        
		<%
		String updateJob = "update JOBS set JOB_NAME = ?,QUALI_REQ =?,SKILL_REQ =?,RESP_REQ =?,EXP_REQ =?,VAC_OPEN =?,CREATEDBY =?,CREATEDON =?,LASTDATE =?,STATUS =?,LOCATION =?   where JOB_CODE = ?";
		
		String FlatNmb = request.getParameter("code");
		int jobCode = Integer.parseInt(FlatNmb);
		
		String Jobname = request.getParameter("jobname");
		String Quali = request.getParameter("quali");
		String Skill = request.getParameter("skill");
		String Resp = request.getParameter("resp");
		String Exp = request.getParameter("exp");
		int jobExp = Integer.parseInt(Exp);
		String Vac = request.getParameter("vac");
		int jobVac = Integer.parseInt(Vac);
		String Crea = request.getParameter("crea");
		String CreadOn = request.getParameter("creadon");
		String Last = request.getParameter("last");
		String Status = request.getParameter("status");
		String Loca = request.getParameter("loca");
		
		try{
			Class.forName("oracle.jdbc.driver.OracleDriver");
			Connection con =DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","advt","advt");
			PreparedStatement ps =con.prepareStatement(updateJob);
			
			ps.setString(1, Jobname);
			ps.setString(2, Quali);
			
			ps.setString(3, Skill);
			ps.setString(4, Resp);
			ps.setInt(5, jobExp);
			ps.setInt(6, jobVac);
			ps.setString(7, Crea);
			ps.setString(8, CreadOn);
			ps.setString(9, Last);
			ps.setString(10, Status);
			ps.setString(11, Loca);
			ps.setInt(12, jobCode);
			int i=ps.executeUpdate();
			
			if(i > 0){%>
			
				<h3>Job Updated Successfully!</h3>
				<% 
			}else{
				System.out.println("Job Updation failed...");
			}
			
		}catch(Exception e){e.printStackTrace();}
		%>
		
		 <div class="btn-container">
		<a href="./job-update-search.html">Update Another University</a>
	<a href="./jobprojob.html"  class="home-link">Back to Home</a>
	 </div>
    </div>
</center>
</body>
</html>