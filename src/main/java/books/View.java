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
public class View {
    String name,subject,author,publisher,isbn,price,book_desc,bookid,orderid,order_date,del_date,ds;

    public View() {
    }

    public View(String name, String subject, String author, String publisher, String isbn, String price, String book_desc, String bookid, String orderid, String order_date, String del_date, String ds) {
        this.name = name;
        this.subject = subject;
        this.author = author;
        this.publisher = publisher;
        this.isbn = isbn;
        this.price = price;
        this.book_desc = book_desc;
        this.bookid = bookid;
        this.orderid = orderid;
        this.order_date = order_date;
        this.del_date = del_date;
        this.ds = ds;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public String getAuthor() {
        return author;
    }

    public void setAuthor(String author) {
        this.author = author;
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

    public String getPrice() {
        return price;
    }

    public void setPrice(String price) {
        this.price = price;
    }

    public String getBook_desc() {
        return book_desc;
    }

    public void setBook_desc(String book_desc) {
        this.book_desc = book_desc;
    }

    public String getBookid() {
        return bookid;
    }

    public void setBookid(String bookid) {
        this.bookid = bookid;
    }

    public String getOrderid() {
        return orderid;
    }

    public void setOrderid(String orderid) {
        this.orderid = orderid;
    }

    public String getOrder_date() {
        return order_date;
    }

    public void setOrder_date(String order_date) {
        this.order_date = order_date;
    }

    public String getDel_date() {
        return del_date;
    }

    public void setDel_date(String del_date) {
        this.del_date = del_date;
    }

    public String getDs() {
        return ds;
    }

    public void setDs(String ds) {
        this.ds = ds;
    }
    public static  ArrayList<View> myacc()
       {
           ArrayList<View> lst=new ArrayList<View>();
           try
           {    Mylib obj=new Mylib();
                Connection cn=obj.createConnection();
                String sql="select * from myorders";
                PreparedStatement p1=cn.prepareStatement(sql);
                ResultSet r1=p1.executeQuery();
                int count=0;
                while(r1.next())
                {
                    View ad=new View();
                    String publisher,isbn,price,book_desc,qty,bookid;
                    ad.setName(r1.getString("book_name"));
                    ad.setBookid(r1.getString("bookid"));
                    ad.setAuthor(r1.getString("author"));
                    ad.setSubject(r1.getString("book_subject"));
                    ad.setPublisher(r1.getString("publisher"));
                    ad.setIsbn(r1.getString("isbn"));
                    ad.setPrice(r1.getString("price"));
                    ad.setBook_desc(r1.getString("book_desc"));
                    ad.setOrder_date(r1.getString("order_date"));
                    ad.setOrderid(r1.getString("orderid"));
                    ad.setDel_date(r1.getString("del_date"));
                    ad.setDs(r1.getString("del_status"));
                    
                    lst.add(ad);
                }
           }
              
           catch(Exception e)
           {
              System.out.println("Error in fetchAll:"+e.getMessage());
           }
           return lst;
       }
    public static  ArrayList<View> Del()
       {
           ArrayList<View> lst=new ArrayList<View>();
           try
           {    Mylib obj=new Mylib();
                Connection cn=obj.createConnection();
                String sql="select * from myorders where del_status=0";
                PreparedStatement p1=cn.prepareStatement(sql);
                ResultSet r1=p1.executeQuery();
                int f=0;
                while(r1.next())
                {
                    View ad=new View();
                    String publisher,isbn,price,book_desc,qty,bookid;
                    ad.setName(r1.getString("book_name"));
                    ad.setBookid(r1.getString("bookid"));
                    ad.setAuthor(r1.getString("author"));
                    ad.setSubject(r1.getString("book_subject"));
                    ad.setPublisher(r1.getString("publisher"));
                    ad.setIsbn(r1.getString("isbn"));
                    ad.setPrice(r1.getString("price"));
                    ad.setBook_desc(r1.getString("book_desc"));
                    ad.setOrder_date(r1.getString("order_date"));
                    ad.setOrderid(r1.getString("orderid"));
                    ad.setDel_date(r1.getString("del_date"));
                    ad.setDs(r1.getString("del_status"));
                    
                    lst.add(ad);
                }
           }
              
           catch(Exception e)
           {
              System.out.println("Error in fetchAll:"+e.getMessage());
           }
           return lst;
       }
     
    
}
