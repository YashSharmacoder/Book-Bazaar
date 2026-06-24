<%@page import="books.Book"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.sql.*"%>
<%@include file="C3.jsp"%>
<%@page import="books.Mylib"%>

<%
   
    
    ArrayList<Book> data=Book.fetchbook();
    for(int i=0;i<data.size();i++)
    {
       
        Book ad=data.get(i);
        String name,subject,author,publisher,isbn,price,book_desc,qty,bid;
        name=ad.getName();
        subject=ad.getSubject();
        author=ad.getAuthor();
        publisher=ad.getPublisher();
        isbn=ad.getIsbn();
        price=ad.getPrice();
        book_desc=ad.getDesc();
        qty=ad.getQuantity();
        bid=ad.getBid();%>
        <div class="row" id="sb1">
            <div class="col-3"></div>
            <div class="col-4">
                <h1>All Books</h1>
         <div style="width:700px; height:auto; float:left">
    <div style="width:500px; height:auto; float:left">
        <form method="post" action="Add_to_cart.jsp"/>
        <h3><%= name %>&nbsp;&nbsp [<%= bid %>]</h3>
        <p>
	Subject : <%= subject %><br/>
        Author : <%= author %><br />
        Publisher : <%= publisher %><br />
        ISBN : <%= isbn %><br />
        Price : <%= price %><br />
        Description : <%= book_desc %><br />
        Available Quantity:<%= qty %><br /><br />
        </p>
        <input type="hidden" name="bid" value="<%=bid%>"/>
        <input type="submit" name="b1" value="Add to cart"/>
      
</form>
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
        </div>
        
        <div class="col-4"></div>
        </div>
                  
                <%
    }
                %>
                <%@include file="C4.jsp" %>