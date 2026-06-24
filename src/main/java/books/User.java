/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package books;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

/**
 *
 * @author yashs
 */
public class User {
    String name,address,city,state,pin,contact,email,pass,cpass;

    public User() {
    }

    public User(String name, String address, String city, String state, String pin, String contact, String email, String pass, String cpass) {
        this.name = name;
        this.address = address;
        this.city = city;
        this.state = state;
        this.pin = pin;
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

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getState() {
        return state;
    }

    public void setState(String state) {
        this.state = state;
    }

    public String getPin() {
        return pin;
    }

    public void setPin(String pin) {
        this.pin = pin;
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
    
     public static  ArrayList<User> fetchAll()
       {
           ArrayList<User> lst=new ArrayList<User>();
           try
           {    Mylib obj=new Mylib();
                Connection cn=obj.createConnection();
                String sql="select * from userdata";
                PreparedStatement p1=cn.prepareStatement(sql);
                ResultSet r1=p1.executeQuery();
                int count=0;
                while(r1.next())
                {
                    User ad=new User();
                    
                    ad.setName(r1.getString("name"));
                    ad.setAddress(r1.getString("address"));
                    ad.setContact(r1.getString("mobile_no"));
                    ad.setEmail(r1.getString("email"));
                    ad.setCity(r1.getString("city"));
                    ad.setState(r1.getString("state"));
                    ad.setPin(r1.getString("pin"));
        
                    
                    lst.add(ad);
                }
           }
              
           catch(Exception e)
           {
              System.out.println("Error in fetchAll:"+e.getMessage());
           }
           return lst;
       }
      public String userdata(String usertype)
    {
        String msg="";
        try
        {
            Mylib obj=new Mylib();
            Connection cn=obj.createConnection(); 
            
            String s1="insert into userdata values(?,?,?,?,?,?,?)";
            String s2="insert into logindata values(?,?,?)";

            PreparedStatement p1=cn.prepareStatement(s1);
            PreparedStatement p2=cn.prepareStatement(s2);

            p1.setString(1, name);
            p1.setString(2, address);
            p1.setString(3, city);
            p1.setString(4, state);
            p1.setString(5, pin);
            p1.setString(6, contact);
            p1.setString(7, email);

            p2.setString(1, email);
            p2.setString(2, pass);
            p2.setString(3, usertype);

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
        public static User fetchOne(String email)
    {
        User ad = null; 

            try 
            {
                Mylib obj = new Mylib(); 
                Connection cn = obj.createConnection(); 

                String sql = "SELECT * FROM userdata WHERE email=?"; 

                PreparedStatement p1 = cn.prepareStatement(sql); 
                p1.setString(1,email);  
                ResultSet r1 = p1.executeQuery(); 

                if (r1.next()) 
                {
                    ad = new User();  // Initialize the Admin object
                    ad.setName(r1.getString("name"));  // Set Admin's name
                    ad.setAddress(r1.getString("address"));
                    ad.setCity(r1.getString("city"));
                    ad.setState(r1.getString("state"));
                    ad.setPin(r1.getString("pin"));// Set Admin's address
                    ad.setContact(r1.getString("mobile_no"));  // Set Admin's contact
                    ad.setEmail(r1.getString("email")); // Set Admin's email
                }
            } catch (Exception e) {
                // Print an error message if an exception occurs
                System.out.println("Error in fetchOne: " + e.getMessage());
            }

    return ad;  // Return the Admin object (could be null if not found)
}
    
    public String update()
    {
        String msg="";
        try
        {
            Mylib obj=new Mylib();
            Connection cn=obj.createConnection();
            String sql="update userdata set name=?,address=?,city=?,state=?,pin=?,mobile_no=? where email=?";
            PreparedStatement p1=cn.prepareStatement(sql);
            p1.setString(1,name);
            p1.setString(2,address);
            p1.setString(3,city);
            p1.setString(4,state);
            p1.setString(5,pin);
            p1.setString(6,contact);
            p1.setString(7,email);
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
     public static  ArrayList<User> order(String email)
       {
           ArrayList<User> lst=new ArrayList<User>();
           try
           {    Mylib obj=new Mylib();
                Connection cn=obj.createConnection();
                String sql="SELECT * FROM userdata WHERE email=?"; 
                PreparedStatement p1=cn.prepareStatement(sql);
                p1.setString(1,email);
                ResultSet r1=p1.executeQuery();
                int f=0;
                while(r1.next())
                {
                    User ad=new User();
                  
                    ad.setName(r1.getString("name"));  // Set Admin's name
                    ad.setAddress(r1.getString("address"));
                    ad.setCity(r1.getString("city"));
                    ad.setState(r1.getString("state"));
                    ad.setPin(r1.getString("pin"));// Set Admin's address
                    ad.setContact(r1.getString("mobile_no"));  // Set Admin's contact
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
      public String getPhoto(String email)
    {
        String photo="nophoto";
        try
        {
            Mylib obj=new Mylib();
            Connection cn=obj.createConnection();
        
            String sql="select photo from userdata where email=?";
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
  
