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
    PreparedStatement pstmt = con.prepareStatement("select * from projects");
  
    ResultSet rs = pstmt.executeQuery();
%>

<h2>Projects</h2>
<table border="2">
<tr>
    <th>NGO ID</th>
    <th>Project ID</th>
    <th>Project Title</th>
    <th>Project Description</th>
    <th>Goal Amount</th>
    <th>Start Date</th>
    <th>Donate</th>
</tr>
<%
while (rs.next()) {
%>
<tr>
    <td><%=rs.getInt("pngold")%></td>
    <td><%=rs.getInt("pid")%></td>
    <td><%=rs.getString("ptitle")%></td>
    <td><%=rs.getString("pdescription")%></td>
    <td><%=rs.getString("goalAmount")%></td>
    <td><%=rs.getString("startDate")%></td>
    <td><a href="n98_donate.jsp?pid=<%=rs.getInt("pid") %>">Donate</a></td>
</tr>

<%
}
%><center>
<a href="n97_donar_option.html">Back To DashBoard</a>
</center>
</table>
</body>
</center>
</html>