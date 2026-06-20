<%-- <%@page import="java.sql.PreparedStatement"%> --%>
<%-- <%@ include file="makecon.jsp" %> --%>
<%@page import="java.sql.*" %>
<%
Class.forName("oracle.jdbc.driver.OracleDriver");
Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","advt","advt");
	PreparedStatement ps= con.prepareStatement("select * from UNIVERS_DET");
	ResultSet rs=ps.executeQuery();
	
%>
<table>
	<tr>
	<th>UNIV ID </th>
		<th>UNIV NAME</th>
			<th>UNIV LOCATION</th>
				<th>UNIV ADDRESS </th>
					<th>WEB ADDRESS </th>
	</tr>
	<%while(rs.next()){ %>
	<tr>
	<td><%=rs.getString(1) %></td>
		<td><%=rs.getString(2) %></td>
			<td><%=rs.getString(3) %></td>
				<td><%=rs.getString(4) %></td>
					<td><%=rs.getString(5) %></td>
	</tr>
<%}
	con.close();%>
</table>