<%@page import="java.util.ArrayList"%>
<%@page import="java.sql.*"%>
<%@include file="C3.jsp"%>
<%@page import="books.Book"%>


<%
     int count=0;
    ArrayList<Book> data=Book.showcart(e1);
    int f=0;
    
    for(int i=0;i<data.size();i++)
    {
        f=1;
        count++;
        Book ad=data.get(i);
        String name,publisher,isbn,price,bookid,subject,author,cid;
        name=ad.getName();
        bookid=ad.getBid();
        subject=ad.getSubject();
        author=ad.getAuthor();
        publisher=ad.getPublisher();
        isbn=ad.getIsbn();
        price=ad.getPrice();
        cid=ad.getCid();
        
 %>
 <div class="row"id="c1">
     <div class="col-3"></div>
     <div class="col-4">
         <h1>MY CART</h1>
 <div style="width:700px; height:auto; float:left">
    <div style="width:500px; height:auto; float:left">
 <form id="form1" method="post" action="order.jsp" />
    
        <h3>Book Name : <%= name %> 
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        Book ID : <%= bookid %>
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        Cart ID:<%=cid%>
        </h3>
        <p>Subject : <%= subject %></p>
        <p>Author : <%= author %></p>
        <p>Publisher : <%= publisher %></p>
        <p>ISBN : <%= isbn %></p>
        <p>Price : <%= price %></p>
        <input type="hidden" name="cid" value="<%=cid%>"/>
        <input type="hidden" name="amt" value="<%=price%>"/>
        <input type="hidden" name="bid" value="<%=bookid%>"/>
        <input type="submit" name="B1" value="Order now"/>
        </form>
    </div>
  <div style="width:200px; height:auto; float:right">
        <%
		String photo=ad.getPhoto(Integer.parseInt(bookid));
                %>
                    <img src="../admin/photo/<%= photo %>" width="150" height="150" />
                <%
                
		%>
        </div> 
 </div>
 </div>
        <div class="col-4"></div>
 </div>
               <%
    }
   if(f==0)
    {
        %>
        <h2>No Books in Cart Continue Shopping</h2>
        <%
    }
    %>
    <%@include file="C4.jsp"%>