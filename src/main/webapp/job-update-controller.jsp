<%@page import="java.sql.*"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Student</title>
<style>
/* Consistent Purple Theme */
body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	background-color: #A06CD5; 
	display: flex;
	justify-content: center;
	align-items: center;
	min-height: 100vh;
	margin: 0;
}

.update-container {
	background-color: white;
	padding: 30px 40px;
	border-radius: 15px;
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
	width: 450px;
	text-align: center;
}

h1 {
	color: #4B0082;
	margin-bottom: 5px;
	font-size: 26px;
}

h2 {
	color: #6a11cb;
	 font-size: 22px;
	margin-bottom: 25px;
	text-decoration: underline;
}

table {
	width: 100%;
	margin-bottom: 20px;
}

td {
	padding: 8px 0;
	text-align: left;
	color: #333;
	font-weight: 500;
}

input[type="text"], input[type="number"] {
	width: 100%;
	padding: 8px;
	border: 1px solid #ccc;
	border-radius: 5px;
	box-sizing: border-box;
}

/* Read-only styling for Roll Number */
input[readonly] {
	background-color: #f0f0f0;
	cursor: not-allowed;
}

.btn-group {
	display: flex;
	gap: 10px;
	justify-content: center;
	margin-bottom: 20px;
}

input[type="submit"], input[type="reset"] {
	padding: 10px 20px;
	border: none;
	border-radius: 5px;
	cursor: pointer;
	font-weight: bold;
	transition: 0.3s;
}

input[type="submit"] {
	background-color: #4B0082;
	color: white;
}

input[type="reset"] {
	background-color: #e0e0e0;
	color: #333;
}

input[type="submit"]:hover {
	background-color: #6a11cb;
}

.nav-links {
	border-top: 1px solid #eee;
	padding-top: 15px;
	display: flex;
	justify-content: space-around;
}

.nav-links a {
	text-decoration: none;
	color: #6a11cb;
	font-size: 14px;
	font-weight: bold;
}

.nav-links a:hover {
	text-decoration: underline;
}
</style>
</head>
<body style="text-align: center">
	<center>
		<div class="update-container">
			<h1>Digital Signature Line</h1>
			<h2>Update Job</h2>
			<%
			String UPDATE_JOB = "select * from JOBS where JOB_CODE = ?";
			String code = request.getParameter("code");
			int Code = Integer.parseInt(code);

			try {

				Class.forName("oracle.jdbc.driver.OracleDriver");
				Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE", "advt", "advt");
				PreparedStatement ps = con.prepareStatement(UPDATE_JOB);
				ps.setInt(1, Code);
				ResultSet rs = ps.executeQuery();
				if (rs.next()) {
			%>
			<form action="./job-update-last.jsp">
				<table>
					<tr>
						<td>Job Code:</td>
						<td><input type="text" disabled="disabled"
							value="<%=rs.getInt(1)%>"> <input type="hidden"
							name="code" value="<%=rs.getInt(1)%>"></td>
					</tr>
					

					<tr>
						<td>Job Name:</td>
						<td><input type="text" name="jobname"
							value="<%=rs.getString(2)%>"></td>
					</tr>
					<tr>
						<td>QUALI_REQ:</td>
						<td><input type="text" name="quali"
							value="<%=rs.getString(3)%>"></td>
					</tr>
					<tr>
						<td>SKILL_REQ:</td>
						<td><input type="text" name="skill"
							value="<%=rs.getString(4)%>"></td>
					</tr>
					<tr>
						<td>RESP_REQ:</td>
						<td><input type="text" name="resp"
							value="<%=rs.getString(5)%>"></td>
					</tr>
					<tr>
						<td>EXP_REQ:</td>
						<td><input type="text" name="exp"
							value="<%=rs.getLong(6)%>"></td>
					</tr>
					<tr>
						<td>VAC_OPEN:</td>
						<td><input type="text" name="vac"
							value="<%=rs.getString(7)%>"></td>
					</tr>
					<tr>
						<td>CREATEDBY:</td>
						<td><input type="text" name="crea"
							value="<%=rs.getString(8)%>"></td>
					</tr>
					<tr>
						<td>CREATEDON:</td>
						<td><input type="text" name="creadon"
							value="<%=rs.getString(9)%>"></td>
					</tr>
					<tr>
						<td>LASTDATE:</td>
						<td><input type="text" name="last"
							value="<%=rs.getString(10)%>"></td>
					</tr>
					<tr>
						<td>STATUS:</td>
						<td><input type="text" name="status"
							value="<%=rs.getString(11)%>"></td>
					</tr>
					<tr>
						<td>LOCATION:</td>
						<td><input type="text" name="loca"
							value="<%=rs.getString(12)%>"></td>
					</tr>
				</table>
				<div class="btn-group">
					<input type="reset" value="clear" />
					<input type="submit" value="Update University" /> 
				</div>

			</form>
			<%
			}
			%>
			<%
			con.close();
			} catch (Exception e) {
			e.printStackTrace();
			}
			%>
			<div class="nav-links">
				<a href="./job-update-search.html">Go Back</a> <a
					href="./jobprojob.html">Go Home</a>
			</div>
		</div>
	</center>
</body>
</html>