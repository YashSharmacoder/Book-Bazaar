<%@page import="books.Book"%>
<%@page import="java.util.ArrayList"%>
<%@include file="B3.jsp"%>
<div class="row">
    <div class="col-4">
</div>
    <div class="col-4">
<h1>Manage your books</h1>

<%
    int count=0;
    
    ArrayList<Book> data=Book.fetchbook();
    for(int i=0;i<data.size();i++)
    {
        count++;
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
        bid=ad.getBid();
        
%>

 <div style="width: 850; height:auto; float: left">
 <h3><%= name %>&nbsp;&nbsp [<%=bid%>]</h3>
    <p>
	Subject : <span style="color:#f00;"><%= subject %></span> <br />
        Author : <span style="color:#00F;"><%= author %></span><br />
        Publisher : <%= publisher %><br />
        ISBN : <%= isbn %><br />
        Price : <span style="color:#F0F; font-weight:bold;"><%= price %></span><br />
        Description : <span style="color:#0c0;"><%= book_desc %></span><br />
        Quantity:<%= qty %>
    </p>
    
   
    
    <table>
        <tr>
            <td>
                <form method="post" action="Book_edit.jsp">
                <input type="hidden" name="H1" value="<%=bid%>"/>
                <input type="submit" name="B1" value="Edit"/>
                </form>
            </td>
            <td>
                <form method="post" action="Deletebook.jsp">
                <input type="hidden" name="bid" value="<%=bid%>" />
                <input type="submit" name="B1" value="Delete" />
                </form>
            </td>
        </tr>
    </table>
 </div>
                
<%
    String photo=ad.getPhoto(Integer.parseInt(bid));
    if(photo.equalsIgnoreCase("nophoto"))
    {
%>
<form method="post" enctype="multipart/form-data" action="UploadPhoto.jsp?bookid=<%= bid %>" >
<p>Photo <label for="F1"></label><input type="file" name="F1" id="F1" /></p>
<p><input type="submit" name="B1" id="B1" value="Upload Photo" /></p>
</form>
<%
     }
     else
     {
%>
    <div style="width: 150; height:auto; float: right">
     <img src="photo/<%= photo %>" width="100" height="100" />
    </div>

<%
      }
 } %>
    </div>
    <div class="col-4"></div>
</div>
 

<%@include file="B4.jsp"%>
