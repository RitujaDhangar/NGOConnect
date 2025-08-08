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
 * Servlet implementation class n3_ngo_register
 */
public class n3_ngo_register extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public n3_ngo_register() {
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
			PreparedStatement pstmt=con.prepareStatement("insert into ngo values (?,?,?,?,?,?)");
			int nid=0;
			pstmt.setInt(1, nid);
			pstmt.setString(2,nname);
			pstmt.setString(3,nfocusArea);
			pstmt.setString(4,ncontact);
			pstmt.setString(5,nemail);
			pstmt.setString(6,npassword);
			
			
			int result = pstmt.executeUpdate();
			if(result > 0){
			    response.sendRedirect("n2_ngo_login.html");
			}

			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
