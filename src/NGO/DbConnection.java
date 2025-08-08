package NGO;

import java.sql.Connection;
import java.sql.DriverManager;

public class DbConnection {
    public static Connection Connect() {
        Connection con = null;
        try {
        	Class.forName("com.mysql.jdbc.Driver");

            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ngoDB", "root", "");
        } catch (Exception e) {
            System.out.println("Connection Error");
        }
        return con;
    }
}

