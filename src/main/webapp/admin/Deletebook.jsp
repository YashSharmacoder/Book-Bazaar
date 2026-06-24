<%@page import="books.Book" %>
<%@include file="B3.jsp" %>
<h3>Delete your book details</h3>
<%
    String bid=request.getParameter("bid");
    System.out.println(bid);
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

   <form id="form1" method="post" action="Deletebook1.jsp" onsubmit="return confirm('Do you really want to delete')"/>
    <p>Name :<%=name%></p>
    <p>Author : <%=author%></p>
    <p>Subject : <%=subject%></p>
    <p>Publisher :<%=publisher%></p>
    <p>ISBN :<%=isbn%></p>
    <p>Unit Price :<%=price%></p>
    <p>Description :<%=book_desc%></p>
    <p>Quantity :<%=qty%></p>
    <p>Book id:<%=bid%></p>
    
        <input type="hidden" name="bid" value="<%=bid%>"/>
     
         <input type="submit" name="B1" id="B1" value="Delete" />
   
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
