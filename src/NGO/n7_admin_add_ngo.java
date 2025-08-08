package NGO;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class n7_admin_add_ngo
 */
public class n7_admin_add_ngo extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public n7_admin_add_ngo() {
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
		
		Connection con=DbConnection.Connect();
		
		String nname=request.getParameter("nname");
		String nfocusArea=request.getParameter("nfocusArea");
		String ncontact=request.getParameter("ncontact");
		String nemail=request.getParameter("nemail");
		String npassword=request.getParameter("npassword");
		
		try {
			PreparedStatement pstmt=con.prepareStatement("insert into ngo (nname, nfocusArea, ncontact, nemail, npassword)values (?,?,?,?,?)");
			
			
			pstmt.setString(1,nname);
			pstmt.setString(2,nfocusArea);
			pstmt.setString(3,ncontact);
			pstmt.setString(4,nemail);
			pstmt.setString(5,npassword);
			
			
			int result = pstmt.executeUpdate();
			if(result > 0){
			    response.sendRedirect("n8_admin_option_view_ngo.jsp");
			}else{
				 response.sendRedirect("error.html");
						
			}

			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
