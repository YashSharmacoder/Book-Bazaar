<%@page import="books.Book"%>
<jsp:useBean id="ct" class="books.Cart"/>
<jsp:setProperty property="*" name="ct"/>
<%@page import="java.sql.*" %>
<%@include file="C3.jsp"%>
<h1>Add To Cart Status</h1>
<%
    String bid=request.getParameter("bid");
    String msg=ct.cartdata(bid,e1);
    Book ad=Book.select(bid);
    if(ad!=null)
  {
      String name,subject,author,publisher,isbn,price,book_desc,qty;
        name=ad.getName();
        subject=ad.getSubject();
        author=ad.getAuthor();
        publisher=ad.getPublisher();
        isbn=ad.getIsbn();
        price=ad.getPrice();
        book_desc=ad.getDesc();
        qty=ad.getQuantity();
        
%>
    
<div style="width:700px; height:auto; float:left">
    <div style="width:500px; height:auto; float:left">
        <h3>Book Name : <%= name %> 
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        Book ID : <%= bid %>
        </h3>
        <p>Subject : <%= subject %></p>
        <p>Author : <%= author %></p>
        <p>Publisher : <%= publisher %></p>
        <p>ISBN : <%= isbn %></p>
        <p>Price : <%= price %></p>
        <p>Description : <%= book_desc %></p>
        <p>Quantity	:	<%= qty %></p>
        <h1>Book Added to Cart Successfully</h1>
        <p><a href="show_book.jsp">Continue Shopping</a></p>
</div> 
        
       <div style="width:200px; height:auto; float:right">
            <%
		String photo=ad.getPhoto(Integer.parseInt(bid));
                %>
                    <img src="../admin/photo/<%= photo %>" width="150" height="150" />
                <%
           
		%>
        </div>
</div>  
        
        
<%
    }
%>
<%=msg%>
    <%@include file="C4.jsp" %>