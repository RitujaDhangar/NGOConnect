package NGO;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class n8_ngo_action_post_project
 */
public class n8_ngo_action_post_project extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public n8_ngo_action_post_project() {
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
		
		 Connection con = DbConnection.Connect();

	        String ptitle = request.getParameter("ptitle");
	        String pdescription = request.getParameter("pdescription");
	        int goalAmount = Integer.parseInt(request.getParameter("goalAmount"));
	        String Date = request.getParameter("startDate");

	        try {
	        	PreparedStatement pstmt = con.prepareStatement(
	        		    "INSERT INTO projects(pngold, ptitle, pdescription, goalAmount, startDate) VALUES (?, ?, ?, ?, ?)",
	        		    PreparedStatement.RETURN_GENERATED_KEYS);

	        		
	            int pngold = GetSet.getNid();

	            pstmt.setInt(1, pngold);
	            pstmt.setString(2, ptitle);
	            pstmt.setString(3, pdescription);
	            pstmt.setInt(4, goalAmount);
	            pstmt.setString(5, Date);

	            int result = pstmt.executeUpdate();

	            if (result > 0) {
	                ResultSet rs = pstmt.getGeneratedKeys();
	                if (rs.next()) {
	                    int pid = rs.getInt(1);
	                    GetSet.setPid(pid);  
	                    response.sendRedirect("n94_view_project.jsp?pid=" + pid); 
	                }
	            } else {
	                response.getWriter().println("<h3 style='color:red;'>Project creation failed.</h3>");
	            }

	        } catch (SQLException e) {
	            e.printStackTrace();
	            response.getWriter().println("<h3 style='color:red;'>Exception: " + e.getMessage() + "</h3>");
	        }
		
	}

}
