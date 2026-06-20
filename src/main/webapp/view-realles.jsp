<%-- <%@page import="java.sql.PreparedStatement"%> --%>
<%-- <%@ include file="makecon.jsp" %> --%>
<%@page import="java.sql.*" %>
<%
Class.forName("oracle.jdbc.driver.OracleDriver");
Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","advt","advt");
	PreparedStatement ps= con.prepareStatement("select * from REALESTATE");
	ResultSet rs=ps.executeQuery();
	
%>
<table>
	<tr>
	<th>FLOT NO</th>
		<th>OWNERS NAME </th>
			<th>FACILITIES </th>
				<th>LOCATION</th>
					<th>ADDRESS</th>
					<th>LAND ACRSL</th>
					<th>CITY </th>
					<th>CONTAS SNO</th>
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
	</tr>
<%}
	con.close();%>
</table>