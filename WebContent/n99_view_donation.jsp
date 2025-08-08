<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="NGO.DbConnection" %>
<%@ page import="NGO.GetSet" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Donation History</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f4f4f4;
            padding: 20px;
        }
        h2 {
            color: #333;
        }
        table {
            width: 80%;
            border-collapse: collapse;
            margin: 20px auto;
            background: #fff;
        }
        th, td {
            padding: 10px;
            border: 1px solid #ccc;
            text-align: center;
        }
        th {
            background-color: #009688;
            color: white;
        }
    </style>
</head>
<body>
    <h2 align="center">My Donation History</h2>

<%
    int doid = GetSet.getDoid(); // Logged-in donor ID
    Connection con = null;
    try {
        con = DbConnection.Connect();
        PreparedStatement ps = con.prepareStatement("SELECT dtid, amount, date FROM donations WHERE doid = ?");
        ps.setInt(1, doid);
        ResultSet rs = ps.executeQuery();

        boolean found = false;
%>
        <table>
            <tr>
                <th>Donation ID</th>
                <th>Amount (₹)</th>
                <th>Date</th>
            </tr>
<%
        while (rs.next()) {
            found = true;
%>
            <tr>
                <td><%= rs.getInt("dtid") %></td>
                <td><%= rs.getInt("amount") %></td>
                <td><%= rs.getString("date") %></td>
            </tr>
<%
        }
        if (!found) {
%>
            <tr>
                <td colspan="3">No donations found.</td>
            </tr>
<%
        }
    } catch (Exception e) {
        out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
    } finally {
        if (con != null) try { con.close(); } catch (SQLException e) { }
    }
%>
        </table>
</body>
</html>
