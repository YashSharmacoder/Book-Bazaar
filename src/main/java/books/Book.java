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
public class Book {
    String name,author,subject,publisher,isbn,unit,desc,quantity,price,bid,cid;

    public Book() {
    }

    public Book(String name, String author, String cid, String subject, String bid, String publisher, String isbn, String unit, String desc, String quantity, String price) {
        this.name = name;
        this.author = author;
        this.subject = subject;
        this.publisher = publisher;
        this.isbn = isbn;
        this.unit = unit;
        this.desc = desc;
        this.quantity = quantity;
        this.price = price;
        this.bid = bid;
        this.cid=cid;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getAuthor() {
        return author;
    }

    public void setAuthor(String author) {
        this.author = author;
    }

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public String getPublisher() {
        return publisher;
    }

    public void setPublisher(String publisher) {
        this.publisher = publisher;
    }

    public String getIsbn() {
        return isbn;
    }

    public void setIsbn(String isbn) {
        this.isbn = isbn;
    }

    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit;
    }

    public String getDesc() {
        return desc;
    }

    public void setDesc(String desc) {
        this.desc = desc;
    }

    public String getQuantity() {
        return quantity;
    }

    public void setQuantity(String quantity) {
        this.quantity = quantity;
    }

    public String getPrice() {
        return price;
    }

    public void setPrice(String price) {
        this.price = price;
    }

    public String getBid() {
        return bid;
    }

    public void setBid(String bid) {
        this.bid = bid;
    }

    public String getCid() {
        return cid;
    }

    public void setCid(String cid) {
        this.cid = cid;
    }

    
   

    
    public String upload()
    {
        String msg="";
        try
        {
            Mylib obj=new Mylib();
            Connection cn=obj.createConnection(); 
            
            String sql="insert into books values(0,?,?,?,?,?,?,?,?,?)";

            PreparedStatement p1=cn.prepareStatement(sql);
            
            p1.setString(1, name);
            p1.setString(2, author);
            p1.setString(3, subject);
            p1.setString(4, publisher);
            p1.setString(5, isbn);
            p1.setString(6, price);
            p1.setString(7, desc);
            p1.setString(8, quantity);
            p1.setString(9, "nophoto");
            int a=p1.executeUpdate();
            if(a==1)
            {
                msg="Book uploaded";

            }
            
            else
            {
                msg="Book not uploaded";
            }

        }
        catch(Exception e)
        {
            msg="Error in book upload"+e.getMessage();
        }
        return msg;
    }
    
    public static  ArrayList<Book> fetchbook()
       {
           ArrayList<Book> lst=new ArrayList<Book>();
           try
           {    Mylib obj=new Mylib();
                Connection cn=obj.createConnection();
                String sql="select * from books";
                PreparedStatement p1=cn.prepareStatement(sql);
                ResultSet r1=p1.executeQuery();
                int count=0;
                while(r1.next())
                {
                    Book ad=new Book();
                    String publisher,isbn,price,book_desc,qty,bookid;
                    ad.setName(r1.getString("book_name"));
                    ad.setAuthor(r1.getString("author"));
                    ad.setSubject(r1.getString("book_subject"));
                    ad.setPublisher(r1.getString("publisher"));
                    ad.setIsbn(r1.getString("isbn"));
                    ad.setPrice(r1.getString("price"));
                    ad.setDesc(r1.getString("book_desc"));
                    ad.setQuantity(r1.getString("qty"));
                    ad.setBid(r1.getString("bookid"));
                    lst.add(ad);
                }
           }
              
           catch(Exception e)
           {
              System.out.println("Error in fetchAll:"+e.getMessage());
           }
           return lst;
       }
    
    public static Book select(String bookid)
    {
        Book ad=null;
        try
        {
            Mylib obj=new Mylib();
            Connection cn=obj.createConnection();
        
            String sql="select * from books where bookid="+bookid;
            
            PreparedStatement p1=cn.prepareStatement(sql);
                
            ResultSet r1=p1.executeQuery();
            if(r1.next())
            {
               ad=new Book();
                ad.setName(r1.getString(2));
                ad.setAuthor(r1.getString(3));
                ad.setPublisher(r1.getString(5));
                ad.setSubject(r1.getString(4));
                ad.setIsbn(r1.getString(6));
                ad.setPrice(r1.getString(7));
                ad.setDesc(r1.getString(8));
                ad.setQuantity(r1.getString(9));
             }
        }
        
        catch(Exception e)
        {
            System.out.println("Error in showing book"+e.getMessage());
        }
        return ad;
        
}
    public String update()
    {
        String msg="";
        try
        {
            Mylib obj=new Mylib();
            Connection cn=obj.createConnection(); 
            
            String sql="update books set book_name=?,author=?,book_subject=?,publisher=?,isbn=?,price=?,book_desc=?,qty=? where bookid=?";

            PreparedStatement p1=cn.prepareStatement(sql);
            
            p1.setString(1, name);
            p1.setString(2, author);
            p1.setString(3, subject);
            p1.setString(4, publisher);
            p1.setString(5, isbn);
            p1.setString(6, price);
            p1.setString(7, desc);
            p1.setString(8, quantity);
            p1.setString(9,bid);
            
            int a=p1.executeUpdate();
            System.out.println("Sql:"+sql);
            System.out.println("a:"+a);
            if(a==1)
            {
                msg="Book details saved";

            }
            
            else
            {
                msg="Book details not saved";
            }

        }
        catch(Exception e)
        {
            msg="Error in changing book details:"+e.getMessage();
        }
        return msg;
    }
     public String delete(String bid)
    {
        String msg="";
        try
        {
            Mylib obj=new Mylib();
            Connection cn=obj.createConnection(); 
            
            String sql="delete from books where bookid="+bid;
            System.out.println(sql);
            
            PreparedStatement p1=cn.prepareStatement(sql);
            
            int a=p1.executeUpdate();
            
            if(a==1)
            {
                msg="Book deleted";

            }
            
            else
            {
                msg="Book not deleted";
            }

        }
        catch(Exception e)
        {
            msg="Error in deleting book:"+e.getMessage();
        }
        return msg;
    }
    
    public static  ArrayList<Book> showcart(String email)
       {
           ArrayList<Book> lst=new ArrayList<Book>();
           try
           {    Mylib obj=new Mylib();
                Connection cn=obj.createConnection();
                String sql="select * from cart where order_status=0 and  email='"+email+"'"; 
                PreparedStatement p1=cn.prepareStatement(sql);
             
                ResultSet r1=p1.executeQuery();
                int count=0;
                while(r1.next())
                {
                    Book ad=new Book();
                    
                    ad.setName(r1.getString("book_name"));
                    ad.setAuthor(r1.getString("author"));
                    ad.setSubject(r1.getString("book_subject"));
                    ad.setPublisher(r1.getString("publisher"));
                    ad.setIsbn(r1.getString("isbn"));
                    ad.setPrice(r1.getString("price"));
                    ad.setCid(r1.getString("cartid"));
                    ad.setBid(r1.getString("bookid"));
                    lst.add(ad);
                }
           }
              
           catch(Exception e)
           {
              System.out.println("Error in fetchAll:"+e.getMessage());
           }
           return lst;
       }
     public static Book confirmdel()
    {
        Book ad=null;
        try
        {
            Mylib obj=new Mylib();
            Connection cn=obj.createConnection();
        
            String sql="select * from myorders where del_status=0";
            
            
            PreparedStatement p1=cn.prepareStatement(sql);
            ResultSet r1=p1.executeQuery();
           
             int f=0;
            while(r1.next())
            {
                f=1;
                ad=new Book();
                String name,author,subject,publisher,isbn,price,cartid;
                
                ad.setName(r1.getString("book_name"));
                ad.setSubject(r1.getString("book_subject"));
                ad.setAuthor(r1.getString("author"));
                ad.setPublisher(r1.getString("publisher"));
                ad.setIsbn(r1.getString("isbn"));
                ad.setPrice(r1.getString("price"));
                ad.setBid(r1.getString("bookid"));
                }
        }
        
        catch(Exception e)
        {
            System.out.println("Error in showing book"+e.getMessage());
        }
        return ad;
        
}
   public String getPhoto(int bookid)
    {
        String photo="";
        try
        {
            Mylib obj=new Mylib();
            Connection cn=obj.createConnection();
        
            String sql="select photo from books where bookid="+bookid;
            PreparedStatement p1=cn.prepareStatement(sql);
            ResultSet r1=p1.executeQuery();
          
            if(r1.next())
            {
                photo=r1.getString(1);
            }
        }
        catch(Exception e)
        {
            System.out.println(e);
        }
        return photo;
    }
   
}    
   