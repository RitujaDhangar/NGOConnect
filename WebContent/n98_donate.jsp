<%@ page import="java.sql.*" %>
<%@ page import="NGO.DbConnection" %>
<%@ page import="NGO.GetSet" %>

<%
    int pid = Integer.parseInt(request.getParameter("pid"));
    GetSet.setPid(pid); 
    int doid = GetSet.getDoid();

    String ptitle = "";
    int goal = 0;

    try {
        Connection con = DbConnection.Connect();
        PreparedStatement ps = con.prepareStatement("SELECT ptitle, goalAmount FROM projects WHERE pid=?");
        ps.setInt(1, pid);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            ptitle = rs.getString("ptitle");
            goal = rs.getInt("goalAmount");
        } else {
            out.println("<h3 style='color:red;'>Project not found.</h3>");
            return;
        }

        rs.close();
        ps.close();
        con.close();

    } catch (Exception e) {
        out.println("<h3 style='color:red;'>Database Error: " + e.getMessage() + "</h3>");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
  <meta charset="ISO-8859-1">
  <title>Donate to <%= ptitle %></title>
  <style>
    body {
      background: url('https://source.unsplash.com/1600x900/?donation,help') no-repeat center center fixed;
      background-size: cover;
      font-family: Arial, sans-serif;
      color: white;
    }
    .container {
      width: 400px;
      margin: 100px auto;
      background: rgba(0, 0, 0, 0.7);
      padding: 30px;
      border-radius: 10px;
      box-shadow: 0 0 15px rgba(0,0,0,0.5);
    }
    h2 {
      text-align: center;
      margin-bottom: 20px;
    }
    label {
      font-weight: bold;
    }
    input {
      width: 100%;
      padding: 10px;
      margin: 10px 0;
      border: none;
      border-radius: 5px;
    }
    button {
      width: 100%;
      padding: 10px;
      background-color: #28a745;
      border: none;
      color: white;
      font-size: 16px;
      border-radius: 5px;
      cursor: pointer;
    }
    button:hover {
      background-color: #218838;
    }
  </style>
</head>
<body>
  <div class="container">
    <h2>Donate to "<%= ptitle %>"</h2>
    <p>Goal Amount:<%= goal %></p>
    <form action="n9_donar_donate" method="post">
      <input type="hidden" name="pid" value="<%= pid %>">

      <label>Donation Amount:</label>
      <input type="number" name="amount" min="1" required>

      <label>Date:</label>
      <input type="text" name="date" required>

      <button type="submit">Donate</button>
    </form>
  </div>
</body>
</html>
