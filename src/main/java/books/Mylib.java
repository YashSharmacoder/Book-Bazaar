
package books;
import java.sql.*;
public class Mylib
{
    public Connection createConnection()
    {
        Connection cn=null;
        try
        {
            Class.forName("com.mysql.jdbc.Driver");
            String dbpath="jdbc:mysql://localhost:3306/mybook";
            String dbuser="root";
            String dbpass="";
            cn =DriverManager.getConnection(dbpath,dbuser,dbpass);
        }
        catch(Exception e)
        {
            System.out.println(e);
        }
        return cn;
    }
}
