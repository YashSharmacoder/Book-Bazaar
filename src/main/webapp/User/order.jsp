<%@page import="java.util.ArrayList"%>
<%@page import="books.Book"%>
<jsp:useBean id="bk" class="books.Cart"/>
<jsp:setProperty property="*" name="bk"/>
<%@page import="books.User"%>
<%@page import="java.sql.*"%>
<%@include file="C3.jsp" %>
 
<%
    bk.setEmail(e1);
    bk.setAmt(request.getParameter("amt"));
    bk.setBid(request.getParameter("bid"));
    bk.setCid(request.getParameter("cid"));
    String msg=bk.order();//Inserting values in bookorders
        
%>
<div class="row" id="o1">
    <div class="col-2"></div>
    <div class="col-8">
<h2>Order Completed and Book will be sent to following address in 4-5 days.</h2>

<%
        int f=0;
        ArrayList<User> data=User.order(e1);
        for(int i=0;i<data.size();i++)
        {
           f=1;
           User ad=data.get(i);
           String name,address,city,state,pin,mobile;
           name=ad.getName();
           address=ad.getAddress();
           city=ad.getCity();
           state=ad.getCity();
           pin=ad.getPin();
           mobile=ad.getContact();
           
                %>
                <h3>Name : <%= name %></h3>
                <p>Address : <%= address %></p>
                <p>City : <%= city %></p>
                <p>State : <%= state %></p>
                <p>PIN : <%= pin %></p>
                <p>Mobile Number : <%= mobile %></p>
                
    
<%

      
       Book b=Book.confirmdel();
       
       if(b!=null)
       {
        String price=b.getPrice();
%>

<h3>Cash on Delivery :<%=price%> INR</h3>
</div>
</div>
<%}
       }   %>
<p><a href="show_book.jsp">Continue Shopping</a></p>
<h3>Thank you for shopping</h3>
<%@include file="C4.jsp"%>