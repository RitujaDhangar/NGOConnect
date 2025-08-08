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
	
    int pid = Integer.parseInt(request.getParameter("pid"));
    Connection con = DbConnection.Connect();
    PreparedStatement pstmt = con.prepareStatement("delete from projects where pid = ?");
    pstmt.setInt(1, pid);

    int i = pstmt.executeUpdate();

    if (i > 0) {
        response.sendRedirect("n92_delele.html");
    } else {
%>
    <h3>Project not found or already deleted.</h3><center>
    <a href="n94_view_project.jsp">Back to View</a>
    </center>
<%
    }
%>
</body>


</html>