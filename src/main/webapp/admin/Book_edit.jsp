<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="books.Mylib"%>
<%@page import="books.Book" %>
<%@page import="java.sql.*"%>
<%@include file="B3.jsp" %>
<h3>Edit your book details</h3>
<%
  String bookid=request.getParameter("H1");
  Book ad=Book.select(bookid);
  if(ad!=null)
  {
      String name,subject,author,publisher,isbn,price,book_desc,qty,bid;
        name=ad.getName();
        subject=ad.getSubject();
        author=ad.getAuthor();
        publisher=ad.getPublisher();
        isbn=ad.getIsbn();
        price=ad.getPrice();
        book_desc=ad.getDesc();
        qty=ad.getQuantity();
        bid=ad.getBid();

  
//String bookid=r1.getString(1);
%>
Bookid:
<%=bookid%>

   <form method="post" action="Book_edit1.jsp">
    <p>
        Name : <input type="text" name="name" id="txt1" value="<%=name%>"/>
    </p>
    
     <p>
        Author : <input type="text" name="author" id="txt2" value="<%=author%>"/>
    </p> 
    <p>
        Subject : <input type="text" name="subject" id="txt3" value="<%=subject%>" />
    </p>
     <p>
        Publisher : <input type="text" name="publisher" id="txt4" value="<%=publisher%>"/>
    </p>
     <p>
        ISBN : <input type="text" name="isbn" id="txt5" value="<%=isbn%>"/>
    </p>
     <p>
        Unit Price : <input type="text" name="price" id="txt6" value="<%=price%>"/>
    </p>
     <p>
         Description : <textarea cols="40" rows="4" name="desc" id="txt7" ><%=book_desc%></textarea>
    </p>
     <p>
        Quantity : <input type="text" name="quantity" id="txt8" value="<%=qty%>"/>
    </p>
    <p>
        <input type="hidden" value="<%=bookid%>" name="bid"/>
    </p>
     <p>
         <input type="submit"  name="B1" id="B1" value="Save changes" />
    </p>
 
</form>

   
    <%
}
    else
    {
    %>
    <h3>No data found</h3>
    <%
        }
    %>
    <%@include file="B4.jsp" %>