<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="NGO.DbConnection" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>View Donors | NGOConnect</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f2f2f2;
            padding: 20px;
        }
        h2 {
            text-align: center;
        }
        table {
            margin: auto;
            border-collapse: collapse;
            width: 80%;
            background-color: #fff;
        }
        th, td {
            padding: 10px;
            border: 1px solid #333;
            text-align: center;
        }
        th {
            background-color: #009879;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f4f4f4;
        }
        a {
            color: red;
            text-decoration: none;
        }
    </style>
</head>
<body>

<%
    Connection con = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    try {
        con = DbConnection.Connect();
        if (con == null) {
            out.println("<h3 style='color:red; text-align:center;'>Database connection failed.</h3>");
        } else {
            pstmt = con.prepareStatement("SELECT * FROM donar");
            rs = pstmt.executeQuery();
%>

<h2>Donors</h2>
<table>
    <tr>
        <th>ID</th>
        <th>Donor Name</th>
        <th>Contact</th>
        <th>Email</th>
        
    </tr>

<%
            while (rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("doid") %></td>
        <td><%= rs.getString("doname") %></td>
        <td><%= rs.getInt("docontact") %></td>
        <td><%= rs.getString("doemail") %></td>
    </tr>
<%
            } 
%>
</table>


<%
        } 
    } catch (Exception e) {
        out.println("<h3 style='color:red; text-align:center;'>Error: " + e.getMessage() + "</h3>");
    } 
%>
<center>
<a href="n6_admin_option.html">Back To DashBoard</a>
</center>
</body>
</html>
