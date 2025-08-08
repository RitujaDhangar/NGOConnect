<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, NGO.DbConnection, NGO.GetSet" %>
<%
    int doid = GetSet.getDoid();

    // ✅ Retrieve from session if GetSet fails
    if (doid <= 0) {
        Object sessionDID = session.getAttribute("doid");
        if (sessionDID != null) {
            doid = Integer.parseInt(sessionDID.toString());
        }
    }

    if (doid <= 0) {
%>
    <h3 style="color:red;">You must be logged in to view donation history.</h3>
    <a href="n97_donar_option.html">Back to Dashboard</a>
<%
        return;
    }

    Connection con = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    int total = 0;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Donation History</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f3f3f3;
            padding: 30px;
        }
        h2 {
            color: #333;
            text-align: center;
        }
        table {
            width: 90%;
            margin: 0 auto;
            border-collapse: collapse;
            background-color: #fff;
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
            background-color: #f9f9f9;
        }
        .total {
            text-align: center;
            margin-top: 20px;
            font-weight: bold;
            font-size: 18px;
        }
        .back-btn {
            margin: 30px auto;
            display: block;
            background-color: #007bff;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            text-align: center;
            width: fit-content;
            border-radius: 5px;
        }
        .back-btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

<h2>My Donation History</h2>

<%
    try {
        con = DbConnection.Connect();
        String query = "SELECT d.dtid, d.amount, d.date, p.ptitle " +
                       "FROM donations d " +
                       "JOIN projects p ON d.pid = p.pid " +
                       "WHERE d.doid = ?";
        pstmt = con.prepareStatement(query);
        pstmt.setInt(1, doid);
        rs = pstmt.executeQuery();

        boolean hasRecords = false;
%>

<table>
    <tr>
        <th>Donation ID</th>
        <th>Project Title</th>
        <th>Amount</th>
        <th>Date</th>
    </tr>

<%
        while (rs.next()) {
            hasRecords = true;
            int dtid = rs.getInt("dtid");
            int amount = rs.getInt("amount");
            String date = rs.getString("date");
            String title = rs.getString("ptitle");
            total += amount;
%>
    <tr>
        <td><%= dtid %></td>
        <td><%= title %></td>
        <td>Rs <%= amount %></td>
        <td><%= date %></td>
    </tr>
<%
        }
%>
</table>

<%
        if (!hasRecords) {
%>
    <p style="text-align:center;">No donations found.</p>
<%
        }
    } catch (Exception e) {
%>
    <p style="color:red; text-align:center;">Error: <%= e.getMessage() %></p>
<%
    }
%>

<p class="total">Total Donated: Rs<%= total %></p>

<a class="back-btn" href="n97_donar_option.html">Back to Dashboard</a>

</body>
</html>
