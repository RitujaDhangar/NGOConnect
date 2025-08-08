<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="NGO.GetSet" %>
<%@ page import="NGO.DbConnection" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>View Projects</title>
</head>
<body>
    <center>
    <h2>My Projects</h2>
    <table border="2" cellpadding="10">
        <tr>
            <th>NGO ID</th>
            <th>Project ID</th>
            <th>Project Title</th>
            <th>Project Description</th>
            <th>Goal Amount</th>
            <th>Start Date</th>
        </tr>

        <%
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            int pngold = GetSet.getNid(); 

            con = DbConnection.Connect();
            pstmt = con.prepareStatement("SELECT * FROM projects WHERE pngold = ?");
            pstmt.setInt(1, pngold);
            rs = pstmt.executeQuery();

            while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("pngold") %></td>
            <td><%= rs.getInt("pid") %></td>
            <td><%= rs.getString("ptitle") %></td>
            <td><%= rs.getString("pdescription") %></td>
            <td><%= rs.getInt("goalAmount") %></td>
            <td><%= rs.getString("startDate") %></td>
        </tr>
        <%
            }
        } catch (Exception e) {
            out.println("<tr><td colspan='6' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
        %>
    </table>
    <br>
    <a href="n93_ngo_option.html">Back To Dashboard</a>
    </center>
</body>
</html>
