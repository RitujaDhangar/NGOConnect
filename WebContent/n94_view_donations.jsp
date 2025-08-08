<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="NGO.DbConnection" %>
<%@ page import="NGO.GetSet" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>NGO Donation History</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f2f2f2;
            padding: 20px;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        table {
            width: 80%;
            margin: 0 auto;
            border-collapse: collapse;
            background-color: white;
        }
        th, td {
            border: 1px solid #ccc;
            padding: 12px;
            text-align: center;
        }
        th {
            background-color: #28a745;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f4f4f4;
        }
        .back-btn {
            display: block;
            width: 200px;
            margin: 30px auto;
            text-align: center;
            background-color: #007bff;
            padding: 10px;
            color: white;
            border-radius: 5px;
            text-decoration: none;
        }
        .back-btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

<%
    Connection con = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    int total = 0;

    try {
        int ngoid = GetSet.getNgold(); 

        con = DbConnection.Connect();
        String sql = "SELECT d.dtid, d.amount, d.date, p.ptitle " +
                     "FROM donations d " +
                     "JOIN projects p ON d.pid = p.pid " +
                     "WHERE p.pngold = ?";
        pstmt = con.prepareStatement(sql);
        pstmt.setInt(1, ngoid);
        rs = pstmt.executeQuery();
%>

<h2>My NGO's Donations</h2>
<table>
    <tr>
        <th>Donation ID</th>
        <th>Project Title</th>
        <th>Amount</th>
        <th>Date</th>
    </tr>

<%
        boolean found = false;
        while (rs.next()) {
            found = true;
            total += rs.getInt("amount");
%>
    <tr>
        <td><%= rs.getInt("dtid") %></td>
        <td><%= rs.getString("ptitle") %></td>
        <td>₹<%= rs.getInt("amount") %></td>
        <td><%= rs.getString("date") %></td>
    </tr>
<%
        }
       
        if (!found) {
%>
    <tr>
        <td colspan="4">No donations received yet.</td>
    </tr>
<%
        }
%>
</table>

<h3 style="text-align:center;">Total Received:Rs<%= total %></h3>

<%
	
    } catch (Exception e) {
        out.println("<h3 style='color:red; text-align:center;'>Error: " + e.getMessage() + "</h3>");
    } 
%>

<a href="n93_ngo_option.html" class="back-btn">Back To Dashboard</a>
</body>
</html>
