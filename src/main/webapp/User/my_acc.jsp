<%@page import="books.View"%>
<%@page import="java.util.ArrayList"%>
<%@page import="books.Cart"%>
<%@page import="books.Book"%>
<%@page import="java.sql.*"%>
<%@include file="C3.jsp"%>
<div class="row" id="a1">
    <div class="col-4">
</div>
    <div class="col-4">
<h3>My Account</h3>
<%
     int f=0;
    int count=0;
    ArrayList<View> b=View.myacc();
  
    
     for(int i=0;i<b.size();i++)
    {
        f=1;
        count++;
        View ad=b.get(i);
        String name,subject,author,publisher,isbn,price,book_desc,bookid, orderid,order_date,del_date,ds;
        name=ad.getName();
        subject=ad.getSubject();
        author=ad.getAuthor();
        publisher=ad.getPublisher();
        isbn=ad.getIsbn();
        price=ad.getPrice();
        book_desc=ad.getBook_desc();
        bookid=ad.getBookid();
        orderid=ad.getOrderid();
        order_date=ad.getOrder_date();
        del_date=ad.getDel_date();
        ds=ad.getDs();
        
   
%>
    
    
        <h3>Book Name : <%= name %> 
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        Book ID : <%= bookid %>
        </h3>
        <p>Subject : <%= subject %><br />
        Author : <%= author %><br />
        Publisher : <%= publisher %><br />
        ISBN : <%= isbn %><br />
        Price : <%= price %><br />
        Description : <%= book_desc %>
        </p>
        
        <p>
            Order Id : <%= orderid %><br />
            Order Date : <%= order_date %><br />
            Delivery Date : <% if(del_date==null) out.println("Not Delivered");else out.println(del_date); %><br />
            
            <%
                int g=Integer.parseInt(ds);
                String msg="";
                if(g==0) 
                {
                    msg="Not Delivered";
                }
                else if(g==1) 
                {
                    msg="Delivered";
                }
                else 
                {
                    msg="Canceled of Returned";
                }

%>
Delivery Status : <%= msg%>
        </p>  
        
        
        
      
    <%}
   
    
     if(f==0)
	{
		%>
		<h2>No orders placed</h2>
		<%
	}
    %>
    </div>
    <div class="col-4"></div>
</div>
<%@include file="C4.jsp" %>