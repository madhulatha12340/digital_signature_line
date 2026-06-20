<%-- <%@page import="java.sql.PreparedStatement"%> --%>
<%-- <%@ include file="makecon.jsp" %> --%>
<%@page import="java.sql.*" %>
<%
Class.forName("oracle.jdbc.driver.OracleDriver");
Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","advt","advt");
	PreparedStatement ps= con.prepareStatement("select * from SUNDAY_CINEMA ");
	ResultSet rs=ps.executeQuery();
	
%>
<table>
	<tr>
	<th>THEETORNO</th>
		<th>THEATENAME  </th>
			<th>LOCATION </th>
				
					<th>ADDRESS  </th>
					<th>MOVIENAME</th>
					<th> MOVIELANGUAGE </th>
					<th>SHOWTIME1 </th>
					<th>SHOWTIME2 </th>
					<th>SHOWTIME3 </th>
					<th>SHOWTIME4 </th>
					<th>PHONENO  </th>
					<th>HERO </th>
					<th>MOVIETYPE  </th>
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
					<td><%=rs.getString(8) %></td>
					<td><%=rs.getString(9) %></td>
					<td><%=rs.getString(10) %></td>
					<td><%=rs.getString(11) %></td>
					<td><%=rs.getString(12) %></td>
					<td><%=rs.getString(13) %></td>
	</tr>
<%}
	con.close();%>
</table>