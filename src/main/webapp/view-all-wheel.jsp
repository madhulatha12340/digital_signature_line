<%-- <%@page import="java.sql.PreparedStatement"%> --%>
<%-- <%@ include file="makecon.jsp" %> --%>
<%@page import="java.sql.*" %>
<%
Class.forName("oracle.jdbc.driver.OracleDriver");
Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","advt","advt");
	PreparedStatement ps= con.prepareStatement("select * from WHEELS");
	ResultSet rs=ps.executeQuery();
	
%>
<table>
	<tr>
	<th>CARCODE </th>
		<th>CARMODEL  </th>
			<th> COSTOFCAR </th>
				
					<th>USEDSOFOR </th>
					<th>CONTACTPER </th>
					
					<th>CONTACTNO  </th>
					<th> CONTACTADDRESS  </th>
					<th>DISCRIPTION </th>
					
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