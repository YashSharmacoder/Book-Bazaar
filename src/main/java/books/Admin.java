/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package books;
import books.Mylib;
import java.sql.*;
import java.util.ArrayList;



/**
 *
 * @author yashs
 */
public class Admin {
    String name,address,contact,email,pass,cpass;

    public Admin() {
    }

    public Admin(String name, String address, String contact, String email, String pass,String cpass) {
        this.name = name;
        this.address = address;
        this.contact = contact;
        this.email = email;
        this.pass = pass;
        this.cpass = cpass;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getContact() {
        return contact;
    }

    public void setContact(String contact) {
        this.contact = contact;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPass() {
        return pass;
    }

    public void setPass(String pass) {
        this.pass = pass;
    }

    public String getCpass() {
        return cpass;
    }

    public void setCpass(String cpass) {
        this.cpass = cpass;
    }
    
    
    
    public String admindata()
    {
        String msg="";
        try
        {
            Mylib obj=new Mylib();
            Connection cn=obj.createConnection(); 
            
            String s1=("insert into admindata values(?,?,?,?)");
            String s2=("insert into logindata values(?,?,?)");

            PreparedStatement p1=cn.prepareStatement(s1);
            PreparedStatement p2=cn.prepareStatement(s2);

            p1.setString(1,name);
            p1.setString(2,contact);
            p1.setString(3, email);
            p1.setString(4,address);

            p2.setString(1, email);
            p2.setString(2,pass);
            p2.setString(3,"admin");

            int a=p1.executeUpdate();
            int b=p2.executeUpdate();

            
            if(a==1 && b==1)
            {
                msg="data saved and login created";
            }
            else if(a==1)
            {
                msg="data saved";

            }
            else if(b==1)
            {
                msg="login created";
            }
            else
            {
                msg="Not data saved and not login created";
            }

        }
        catch(Exception e)
        {
            msg="Error in data saved"+e.getMessage();
        }
        return msg;
    }
    
    public static Admin fetchOne(String email)
    {
        Admin ad = null; 

            try 
            {
                Mylib obj = new Mylib(); 
                Connection cn = obj.createConnection(); 

                String sql = "SELECT * FROM admindata WHERE email=?"; 

                PreparedStatement p1 = cn.prepareStatement(sql); 
                p1.setString(1,email);  
                ResultSet r1 = p1.executeQuery(); 

                if (r1.next()) 
                {
                    ad = new Admin();  // Initialize the Admin object
                    ad.setName(r1.getString("name"));  // Set Admin's name
                    ad.setAddress(r1.getString("address"));  // Set Admin's address
                    ad.setContact(r1.getString("contact"));  // Set Admin's contact
                    ad.setEmail(r1.getString("email"));  // Set Admin's email
                }
            } catch (Exception e) {
                // Print an error message if an exception occurs
                System.out.println("Error in fetchOne: " + e.getMessage());
            }

    return ad;  // Return the Admin object (could be null if not found)
}
    
    public String Changepass(String email,String npass)
    {
        String msg="";
        try
        {
            Mylib obj=new Mylib();
            Connection cn=obj.createConnection();
            if(npass.equals(cpass)==false)
                {
                    msg="Error:Check new and confirm password";
                }
            else
            {
                String sql="update logindata set passwd=? where username=? AND passwd=?";
                PreparedStatement p1=cn.prepareStatement(sql);
                p1.setString(1,npass);
                p1.setString(2,email);
                p1.setString(3,pass);
                int a=p1.executeUpdate();
                if(a==1)
                {
                    msg="Password is change successfully";
                }
                else
                {
                    msg="Error:Incorrect old Password";
                }   
            }
        }
        catch(Exception e)
        {
          msg="Error in changing password:"+e.getMessage();
        }
        return msg;
    }
     public static  ArrayList<Admin> fetchAll()
       {
           ArrayList<Admin> lst=new ArrayList<Admin>();
           try
           {    Mylib obj=new Mylib();
                Connection cn=obj.createConnection();
                String sql="select * from admindata";
                PreparedStatement p1=cn.prepareStatement(sql);
                ResultSet r1=p1.executeQuery();
                int count=0;
                while(r1.next())
                {
                    Admin ad=new Admin();
                    
                    ad.setName(r1.getString("name"));
                    ad.setAddress(r1.getString("address"));
                    ad.setContact(r1.getString("contact"));
                    ad.setEmail(r1.getString("email"));
                    
                    lst.add(ad);
                }
           }
              
           catch(Exception e)
           {
              System.out.println("Error in fetchAll:"+e.getMessage());
           }
           return lst;
       }
  public String update()
    {
        String msg="";
        try
        {
            Mylib obj=new Mylib();
            Connection cn=obj.createConnection();
            String sql="update admindata set name=?,address=?,contact=? where email=?";
            PreparedStatement p1=cn.prepareStatement(sql);
            p1.setString(1,name);
            p1.setString(2,address);
            p1.setString(3,contact);
            p1.setString(4,email);
            int a=p1.executeUpdate();
            if(a==1)
            {
                msg="Data changed and saved successfully";
            }
            else
            {
                 msg="no data found";
            }
            
        }
       
        catch(Exception e)
        {
            msg="Error in Updatedata:"+e.getMessage();
        }
        return msg;
    }
    public String getPhoto(String email)
    {
        String photo="nophoto";
        try
        {
            Mylib obj=new Mylib();
            Connection cn=obj.createConnection();
        
            String sql="select photo from admindata where email=?";
            PreparedStatement p1=cn.prepareStatement(sql);
            p1.setString(1, email);
            ResultSet r1=p1.executeQuery();
          
            if(r1.next())
            {
                photo=r1.getString("photo");
            }
        }
        catch(Exception e)
        {
            System.out.println(e);
        }
        return photo;
    }
     
}
