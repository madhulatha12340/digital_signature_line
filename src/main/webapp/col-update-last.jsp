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
        <h2>Update College</h2>
        
		<%
		String updateCollege = "update COLLAGE_DET set UNIVID = ?,COLLAGENAME = ?,COLLAGELOCATION =?,COLLAGEADDRESS =?,WEBADDRESS =?,ABOUTCOLLAGE =?,ESTABLISHEDDATE =? where COLLAGEID = ?";
		
		String ColId = request.getParameter("colid");
		int clgId = Integer.parseInt(ColId);
		String UniId = request.getParameter("uniid");
		String name = request.getParameter("colname");
		String loc = request.getParameter("colloc");
		String coladd = request.getParameter("coladd");
		String webadd = request.getParameter("colwebadd");
		String colabo = request.getParameter("colabo");
		String coleod = request.getParameter("coleod");
		try{
			Class.forName("oracle.jdbc.driver.OracleDriver");
			Connection con =DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","advt","advt");
			PreparedStatement ps =con.prepareStatement(updateCollege);
			
			ps.setString(1, UniId);
			ps.setString(2, name);
			ps.setString(3, loc);
			ps.setString(4, coladd);
			ps.setString(5, webadd);
			ps.setString(6, colabo);
			ps.setString(7, coleod);
			ps.setInt(8, clgId);
			int i=ps.executeUpdate();
			
			if(i > 0){%>
			
				<h3>University Updated Successfully!</h3>
				<% 
			}else{
				System.out.println("University Updation failed...");
			}
			
		}catch(Exception e){e.printStackTrace();}
		%>
		
		 <div class="btn-container">
		<a href="./uni-update-search.html">Update Another University</a>
	<a href="./edu_test.htm"  class="home-link">Back to Home</a>
	 </div>
    </div>
</center>
</body>
</html>