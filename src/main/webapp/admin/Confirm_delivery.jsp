<%@page import="java.sql.Connection"%>
<%@page import="books.Mylib"%>
<%@page import="books.View"%>
<%@page import="java.util.ArrayList"%>
<%@page import="books.User"%>
<%@page import="books.Book"%>
<%@include file="B3.jsp" %>
<%
    int f=0;
    ArrayList<View> data=View.Del();
    for(int i=0;i<data.size();i++)
    {
       f=1;
       View bk=data.get(i);
       String name,bookid,subject,author,desc,publisher,isbn,price,oid,od;
       
       name=bk.getName();
       author=bk.getAuthor();
       subject=bk.getSubject();
       
       publisher=bk.getPublisher();
       isbn=bk.getIsbn();
       price=bk.getPrice();
       desc=bk.getBook_desc();
       bookid=bk.getBookid();
       oid=bk.getOrderid();
       od=bk.getOrder_date();
       
%>
    <div style="width:700px; height:auto; float:left">
    <div style="width:500px; height:auto; float:left">
   
        <h3>Book Name : <%= name %> 
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        Book ID : <%= bookid %>
</h3>
<p>Subject : <%= subject %></p>
        <p>Author : <%= author %></p>
        <p>Publisher : <%= publisher %></p>
        <p>ISBN : <%= isbn %></p>
        <p>Price : <%= price %></p>
        <%
   
   User ur=User.fetchOne(e1);
        if(ur!=null)
        {
            String uname,address,city,state,pin,mobile_no,email;
            uname=ur.getName();
            address=ur.getAddress();
            city=ur.getCity();
            state=ur.getState();
            pin=ur.getPin();
            mobile_no=ur.getContact();
            email=ur.getEmail();
            %>
            <p>
                Name : <%= uname %><br/>
                Address : <%= address %><br/>
                City : <%= city %><br/>
                State : <%= state %><br/>
                PIN : <%= pin %><br/>
                Mobile : <%= mobile_no %><br/>
                Email : <%= email %>
            </p>
            <%}
        %>
        <h1>Order id: <%=oid%></h1>
        <form method="post" action="Confirm_delivery1.jsp">
            <input type="hidden" name="oid" value="<%= oid %>" />
            <input type="submit" name="B1" value="Confirm" />
        </form>
      
    </div>
             <div style="width:200px; height:auto; float:right">
        <%
                Book b=new Book();
		String photo=b.getPhoto(Integer.parseInt(bookid));
                %>
                    <img src="../admin/photo/<%= photo %>" width="150" height="150" />
                <%
                
		%>
             </div>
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
  
<%@include file="B4.jsp" %>