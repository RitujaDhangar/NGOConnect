<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="NGO.*" %>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
	
    int nid = Integer.parseInt(request.getParameter("nid"));
    Connection con = DbConnection.Connect();
    PreparedStatement pstmt = con.prepareStatement("delete from ngo where nid = ?");
    pstmt.setInt(1, nid);

    int i = pstmt.executeUpdate();

    if (i > 0) {
        response.sendRedirect("n92_delele.html");
    } else {
%>
    <h3>NGO not found or already deleted.</h3><center>
    <a href="n9_admin_option_view_donars">back to View Donars</a>
    </center>
<%
    }
%>
</body>


</html>