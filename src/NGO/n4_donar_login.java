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
 * Servlet implementation class n4_donar_login
 */
public class n4_donar_login extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public n4_donar_login() {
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
		
		String doemail=request.getParameter("doemail");
		String dopassword=request.getParameter("dopassword");
		
		try {
			PreparedStatement pstmt = con.prepareStatement("Select * from donar where doemail=? and dopassword = ?");
			pstmt.setString(1, doemail);
			pstmt.setString(2, dopassword);
			ResultSet rs = pstmt.executeQuery();
			if(rs.next()){
				
				int doid=rs.getInt(1);
				GetSet.setDoid(doid);
				if(rs.getString("doemail").equals(doemail) && rs.getString("dopassword").equals(dopassword)){
					response.sendRedirect("n97_donar_option.html");
				}else{
					response.sendRedirect("index.html");

				}
			}
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
