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
import javax.servlet.http.HttpSession;

public class n2_ngo_login extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public n2_ngo_login() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Connection con = DbConnection.Connect();
        String nemail = request.getParameter("nemail");
        String npassword = request.getParameter("npassword");

        try {
            PreparedStatement pstmt = con.prepareStatement("SELECT * FROM ngo WHERE nemail=? AND npassword=?");
            pstmt.setString(1, nemail);
            pstmt.setString(2, npassword);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                int nid = rs.getInt("nid");

                
                GetSet.setNid(nid);

                
                HttpSession session = request.getSession();
                session.setAttribute("nid", nid);

                
                response.sendRedirect("n93_ngo_option.html");
            } else {
                
                response.sendRedirect("index.html");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("error.html");  
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        response.getWriter().append("Served at: ").append(request.getContextPath());
    }
}
