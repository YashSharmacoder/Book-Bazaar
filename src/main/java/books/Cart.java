/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package books;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

/**
 *
 * @author yashs
 */
public class Cart {
    String cid,bid,bdate,os,email,oid,amt,od,dd,ds;

    public Cart() {
    }

    public Cart(String cid,String oid,String amt,String od,String dd,String ds, String bid, String bdate, String os, String email) {
        this.cid = cid;
        this.bid = bid;
        this.bdate = bdate;
        this.os = os;
        this.email = email;
        this.amt=amt;
        this.od=od;
        this.oid=oid;
        this.dd=dd;
        this.ds=ds;
        
    }
    

    public String getCid() {
        return cid;
    }

    public void setCid(String cid) {
        this.cid = cid;
    }

    public String getBid() {
        return bid;
    }

    public void setBid(String bid) {
        this.bid = bid;
    }

    public String getBdate() {
        return bdate;
    }

    public void setBdate(String bdate) {
        this.bdate = bdate;
    }

    public String getOs() {
        return os;
    }

    public void setOs(String os) {
        this.os = os;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getOid() {
        return oid;
    }

    public void setOid(String oid) {
        this.oid = oid;
    }

    public String getAmt() {
        return amt;
    }

    public void setAmt(String amt) {
        this.amt = amt;
    }

    public String getOd() {
        return od;
    }

    public void setOd(String od) {
        this.od = od;
    }

    public String getDd() {
        return dd;
    }

    public void setDd(String dd) {
        this.dd = dd;
    }

    public String getDs() {
        return ds;
    }

    public void setDs(String ds) {
        this.ds = ds;
    }
    
     
    public String cartdata(String bid,String email)
    {
        String msg="";
        try
        {
            Mylib obj=new Mylib();
            Connection cn=obj.createConnection(); 
            
           String sql="insert into mycart values(?,?,?,?,?)";

           PreparedStatement p1=cn.prepareStatement(sql);
           java.sql.Date dt=new java.sql.Date(new java.util.Date().getTime());

            p1.setInt(1, 0);
            p1.setString(2, bid);
            p1.setDate(3, dt);
            p1.setInt(4, 0);
            p1.setString(5,email);
            

            int a=p1.executeUpdate();
            if(a==1)
            {
                msg="Data saved";
            }
            else
            {
                msg="Data not saved";
            }
       }
        catch(Exception e)
        {
            msg="Error in data saved"+e.getMessage();
        }
        return msg;
    }
    public String order()
    {
        String msg="";
        try
        {
             Mylib obj=new Mylib();
       
            Connection cn=obj.createConnection();
            String sql="insert into bookorders values(?,?,?,?,?,?,?,?)";
            PreparedStatement p1=cn.prepareStatement(sql);

            java.sql.Date dt=new java.sql.Date(new java.util.Date().getTime());

            p1.setInt(1, 0);
            p1.setString(2,bid);
            p1.setString(3,cid);
            p1.setString(4,amt);
            
            p1.setDate(5,dt);
            p1.setDate(6,dt);
            p1.setInt(7,0);
            p1.setString(8,email);
            
            
            int a=p1.executeUpdate();
            
            if(a==1)
            {
                msg="order placed";
            }
            else
            {
                msg="No order placed";
            }
        }
        catch(Exception e)
        {
            
            msg="Error in Order:"+e.getMessage();
        }
        return msg;
    }
    public String updateOrder(String cartid)
    {
        String msg="";
        try
            {
                Mylib obj=new Mylib();
                Connection cn=obj.createConnection();
                String sql="update cart set order_status=1 where cartid="+cartid;
                PreparedStatement p1=cn.prepareStatement(sql);
                int a=p1.executeUpdate();
                 if(a==1)
                    {
                        msg="order status updated";
                    }
                    else
                    {
                        msg="order status not updated";
                    }  
            }       

            catch(Exception e)
            {
                 msg="Error in UpdatOrder:"+e.getMessage();
            }
        return msg;
    }
    public static Cart myacc(String email)
    {
        Cart ad=null;
        try
        {
            Mylib obj=new Mylib();
            Connection cn=obj.createConnection();
        
            String sql="select * from bookorders where email='"+email+"'";
            
            
            PreparedStatement p1=cn.prepareStatement(sql);
            ResultSet r1=p1.executeQuery();
             int f=0;
            while(r1.next())
            {
                f=1;
                ad=new Cart();
                ad.setOid(r1.getString("orderid"));
                ad.setOd(r1.getString("order_date"));
                ad.setDd(r1.getString("del_date"));
                ad.setDs(r1.getString("del_status"));
                ad.setBid(r1.getString("bookid"));
               }
        }
        
        catch(Exception e)
        {
            System.out.println("Error in showing book"+e.getMessage());
        }
        return ad;
        
}
  
                    
                    
               
           
     public String del()
    {
        String msg="";
        try
            {
                Mylib obj=new Mylib();
                Connection cn=obj.createConnection();
                String sql="update bookorders set del_date=?, del_status=1 where orderid=?";
               
                PreparedStatement p1=cn.prepareStatement(sql);
                java.sql.Date dt=new java.sql.Date(new java.util.Date().getTime());
                p1.setDate(1, dt);
                p1.setInt(2,Integer.parseInt(oid));
                
                
                int a=p1.executeUpdate();
                
                 if(a==1)
                    {
                        msg="Confirm order status updated";
                    }
                    else
                    {
                        msg="Confirm order status not updated";
                    }  
            }       

            catch(Exception e)
            {
                 msg="Error in Confirm Order:"+e.getMessage();
            }
        return msg;
    }
   

    
}
