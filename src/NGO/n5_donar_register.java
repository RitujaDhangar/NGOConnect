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
 * Servlet implementation class n5_donar_register
 */
public class n5_donar_register extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public n5_donar_register() {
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
		
		String doname=request.getParameter("doname");
		String docontact=request.getParameter("docontact");
		String doemail=request.getParameter("doemail");
		String dopassword=request.getParameter("dopassword");
		
		
		try {
			PreparedStatement pstmt=con.prepareStatement("insert into donar values (?,?,?,?,?)");
			int doid=0;
			pstmt.setInt(1, doid);
			pstmt.setString(2,doname);
			pstmt.setString(3,docontact);
			pstmt.setString(4,doemail);
			pstmt.setString(5,dopassword);
			
			
			int result = pstmt.executeUpdate();
			if(result > 0){
			    response.sendRedirect("n4_donar_login.html");
			}

			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
