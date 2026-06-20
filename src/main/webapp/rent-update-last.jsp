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
        <h2>Update Rentals</h2>
        
		<%
		String UPDATE_RENTAL = "update RENTALS set OWNERSNAME = ?,FACILITIES = ?,LOCATION = ?,ADDRESS =? ,RENT =?,ADAVANCE =?,CITY =?,CONTACTNO =?    where HOUSENO = ?";
		
		String houseNmb = request.getParameter("housenmb");
		
		String name = request.getParameter("housename");
		String houseFac = request.getParameter("housefac");
		String houseLoc = request.getParameter("houseloc");
		String houseAdd = request.getParameter("houseadd");
		String houseRent = request.getParameter("houserent");
		long housRent = Long.parseLong(houseRent);
		String houseAdv = request.getParameter("houseadv");
		long houAdv = Long.parseLong(houseAdv);
		String houseCity = request.getParameter("housecity");
		String conNmb = request.getParameter("connmb");
		long ConNo = Long.parseLong(conNmb);
		/* int uniId = Integer.parseInt(universityId);*/
		try{
			Class.forName("oracle.jdbc.driver.OracleDriver");
			Connection con =DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","advt","advt");
			PreparedStatement ps =con.prepareStatement(UPDATE_RENTAL);
			
			ps.setString(1, name);
			ps.setString(2, houseFac);
			ps.setString(3, houseLoc);
			ps.setString(4, houseAdd);
			ps.setLong(5, housRent);
			ps.setLong(6, houAdv);
			ps.setString(7, houseCity);
			ps.setLong(8, ConNo);
			ps.setString(9, houseNmb);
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
		<a href="./rent-updatet-search.html">Update Another Rental</a>
	<a href="./rentaldesc.html"  class="home-link">Back to Home</a>
	 </div>
    </div>
</center>
</body>
</html>