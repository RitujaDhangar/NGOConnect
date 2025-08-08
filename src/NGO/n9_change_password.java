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
 * Servlet implementation class n9_change_password
 */
public class n9_change_password extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public n9_change_password() {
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
        String oldpass = request.getParameter("oldpass");
        String newpass = request.getParameter("newpass");

        try {
            Connection con = DbConnection.Connect();

            PreparedStatement ps = con.prepareStatement("SELECT * FROM donar WHERE doemail=? AND dopassword=?");
            ps.setString(1, email);
            ps.setString(2, oldpass);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                PreparedStatement update = con.prepareStatement("UPDATE donar SET dopassword=? WHERE doemail=?");
                update.setString(1, newpass);
                update.setString(2, email);

                int updated = update.executeUpdate();

                if (updated > 0) {
                    response.sendRedirect("last.html"); // success
                } else {
                    response.sendRedirect("error.html"); // update failed
                }
            } else {
                response.sendRedirect("error.html"); // old password/email mismatch
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;'>Exception: " + e.getMessage() + "</h3>");
        }
    }

		
		
		
	}


