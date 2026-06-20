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

	<div class="success-card">
        <div class="system-title">Digital Signature Line</div>
        <h2>Update Cinema</h2>
        
		<%
		String updateJob = "update SUNDAY_CINEMA set THEATENAME = ?,LOCATION =?,ADDRESS =?,MOVIENAME =?,MOVIELANGUAGE =?,SHOWTIME1 =?,SHOWTIME2 =?,SHOWTIME3 =?,SHOWTIME4 =?,PHONENO =?,HERO =? ,MOVIETYPE =?   where THEETORNO = ?";
		
		String theonmb = request.getParameter("theonmb");
		int theoNmb = Integer.parseInt(theonmb);
		
		String theoName = request.getParameter("theoname");
		String Loca = request.getParameter("loca");
		String Addr = request.getParameter("addr");
		String movName = request.getParameter("movname");
		String movLan = request.getParameter("movlan");
		
		String show1 = request.getParameter("show1");
		
		String show2 = request.getParameter("show2");
		String show3 = request.getParameter("show3");
		String show4 = request.getParameter("show4");
		String phno = request.getParameter("phno");
		long phNo = Long.parseLong(phno);
		String hero = request.getParameter("hero");
		String movtype = request.getParameter("movtype");
	
		
		try{
			Class.forName("oracle.jdbc.driver.OracleDriver");
			Connection con =DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","advt","advt");
			PreparedStatement ps =con.prepareStatement(updateJob);
			
			ps.setString(1, theoName);
			ps.setString(2, Loca);
			
			ps.setString(3, Addr);
			ps.setString(4, movName);
			ps.setString(5, movLan);
			ps.setString(6, show1);
			ps.setString(7, show2);
			ps.setString(8, show3);
			ps.setString(9, show4);
			ps.setLong(10, phNo);
			ps.setString(11, hero);
			ps.setString(12, movtype);
			ps.setInt(13, theoNmb);
			int i=ps.executeUpdate();
			
			if(i > 0){%>
			
				<h3>Cinema Updated Successfully!</h3>
				<% 
			}else{
				System.out.println("Cinema Updation failed...");
			}
			
		}catch(Exception e){e.printStackTrace();}
		%>
		
		 <div class="btn-container">
		<a href="./cineme-update-search.html">Update Another University</a>
	<a href="./cinemadesc.html"  class="home-link">Back to Home</a>
	 </div>
    </div>
</center>
</body>
</html>