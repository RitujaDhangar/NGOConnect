package NGO;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class n9_ngo_changepassword
 */
public class n9_ngo_changepassword extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public n9_ngo_changepassword() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
		

        String email = request.getParameter("email");
        String oldPass = request.getParameter("oldpass");
        String newPass = request.getParameter("newpass");

        try {
        	Connection con = DbConnection.Connect(); 

            
            PreparedStatement pst = con.prepareStatement("SELECT * FROM ngo WHERE nemail = ? AND npassword = ?");
            pst.setString(1, email);
            pst.setString(2, oldPass);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                
                String updateQuery = "UPDATE ngo SET npassword = ? WHERE nemail = ?";
                PreparedStatement pst1 = con.prepareStatement("UPDATE ngo SET npassword = ? WHERE nemail = ?");
                pst1.setString(1, newPass);
                pst1.setString(2, email);
                int rowsUpdated = pst1.executeUpdate();

                if (rowsUpdated > 0) {
                 response.sendRedirect("last.html");
                 } else {
                	 response.sendRedirect("error.html"); 
                 }
            } else {
            	response.sendRedirect("error.html");
            }

        } catch (Exception e) {
            System.out.println("<script>alert('Error: " + e.getMessage() + "'); window.history.back();</script>");
        } 
		
		
		
	}

}
