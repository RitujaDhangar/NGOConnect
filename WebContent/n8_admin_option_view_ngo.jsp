<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
    <%@ page import="NGO.GetSet" %>
    <%@ page import="NGO.*" %>
    <%@ page import="NGO.DbConnection" %>
    
    <%@ page import="java.sql.*" %>
   
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title></title>
</head>
<center>
<body>
<%
   
    Connection con = DbConnection.Connect();
    PreparedStatement pstmt = con.prepareStatement("select * from ngo");
  
    ResultSet rs = pstmt.executeQuery();
%>

<h2>Non-Governmental Organizations</h2>
<table border="2">
<tr>
    <th>ID</th>
    <th>NGO Name</th>
    <th>NGO Focus Area</th>
    <th>Contact</th>
    <th>Email</th>
    <th>Action</th>
</tr>
<%
while (rs.next()) {
%>
<tr>
    <td><%=rs.getInt("nid")%></td>
    <td><%=rs.getString("nname")%></td>
    <td><%=rs.getString("nfocusArea")%></td>
    <td><%=rs.getString("ncontact")%></td>
    <td><%=rs.getString("nemail")%></td>
    
    <td><a href="n9_admin_option_delete_ngo.jsp?nid=<%=rs.getInt("nid")%>">Delete</a></td>
</tr>
<%
}
%><center>
<a href="n6_admin_option.html">Back To DashBoard</a>
</center>
</table>
</body>
</center>
</html>