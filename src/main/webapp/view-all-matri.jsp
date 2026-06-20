<%-- <%@page import="java.sql.PreparedStatement"%> --%>
<%-- <%@ include file="makecon.jsp" %> --%>
<%@page import="java.sql.*" %>
<%
Class.forName("oracle.jdbc.driver.OracleDriver");
Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","advt","advt");
	PreparedStatement ps= con.prepareStatement("select * from MATRIMONIAL_DET");
	ResultSet rs=ps.executeQuery();
	
%>
<table>
	<tr>
	<th>NAME  </th>
		<th>AGE  </th>
			<th>  MAILID  </th>
				
					<th> GENDER  </th>
					<th>RELIGION   </th>
					
					<th>MARTIALSTATUS  </th>
					<th>DOB  </th>
					<th>HEIGHT  </th>
					<th>OCCUPATION </th>
					<th>NAMEOFRES  </th>
					<th> COUNTRY </th>
					<th>EDUQUAL</th>
					<th>CONTACTNUMBER   </th>
					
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