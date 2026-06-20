<%-- <%@page import="java.sql.PreparedStatement"%> --%>
<%-- <%@ include file="makecon.jsp" %> --%>
<%@page import="java.sql.*" %>
<%
Class.forName("oracle.jdbc.driver.OracleDriver");
Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","advt","advt");
	PreparedStatement ps= con.prepareStatement("select * from COURSE_DET");
	ResultSet rs=ps.executeQuery();
	
%>
<table>
	<tr>
	<th>COURSE ID</th>
		<th>COLLAGE ID</th>
			<th>COURSE NAME</th>
				<th>NO OF SEAT </th>
					<th>DURATION OF COURSE</th>
					<th>FEE DETAIL</th>
					<th>COURCE START DATE </th>
	</tr>
	<%while(rs.next()){ %>
	<tr>
	<td><%=rs.getString(1) %></td>
		<td><%=rs.getString(2) %></td>
			<td><%=rs.getString(3) %></td>
				<td><%=rs.getString(4) %></td>
					<td><%=rs.getString(5) %></td>
					<td><%=rs.getString(6) %></td>
					<td><%=rs.getString(7) %></td>
	</tr>
<%}
	con.close();%>
</table>