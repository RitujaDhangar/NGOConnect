package NGO;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class n9_donar_donate extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		
		int amount = Integer.parseInt(request.getParameter("amount"));
		String date = request.getParameter("date");
		int pid = Integer.parseInt(request.getParameter("pid"));

		try (Connection con = DbConnection.Connect()) {

			
			int doid = GetSet.getDoid();
			
			PreparedStatement getGoal = con.prepareStatement("SELECT goalAmount FROM projects WHERE pid=?");
			getGoal.setInt(1, pid);
			ResultSet goalRs = getGoal.executeQuery();

			if (!goalRs.next()) {
				response.getWriter().println("<h3 style='color:red;'>Project not found.</h3>");
				return;
			}

			int currentGoal = goalRs.getInt("goalAmount");
			int remainingAmount = currentGoal - amount;

			if (remainingAmount < 0) {
				response.getWriter().println("<h3 style='color:red;'>Donation exceeds project goal.</h3>");
				return;
			}

			
			PreparedStatement insert = con.prepareStatement(
				"INSERT INTO donations(amount, date, doid, pid) VALUES (?, ?, ?, ?)");
			insert.setInt(1, amount);
			insert.setString(2, date);
			insert.setInt(3, doid);
			insert.setInt(4, pid);

			int inserted = insert.executeUpdate();

			if (inserted > 0) {
				
				PreparedStatement update = con.prepareStatement("UPDATE projects SET goalAmount=? WHERE pid=?");
				update.setInt(1, remainingAmount);
				update.setInt(2, pid);
				update.executeUpdate();

				
				GetSet.setPid(pid);

				response.sendRedirect("n99_Thanks.html");
			} else {
				response.sendRedirect("error.html");
			}

		} catch (SQLException e) {
			e.printStackTrace();
			response.getWriter().println("<h3 style='color:red;'>SQL Error: " + e.getMessage() + "</h3>");
		} catch (Exception e) {
			e.printStackTrace();
			response.getWriter().println("<h3 style='color:red;'>Exception: " + e.getMessage() + "</h3>");
		}
	}
}
