/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package ActionPage;

/**
 *
 * @author Kavi Raja
 */
import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/spammer", "root", "root");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }
}
