<%@page import="books.User"%>
<%@page import="java.sql.*" %>
<%@include file="C3.jsp" %>
<h1>Profile</h1>
<%
   User ad=User.fetchOne(e1);
   if(ad!=null)
   {
       String name,address,contact,email,state,pin,city;
          name=ad.getName();
          address=ad.getAddress();
          city=ad.getCity();
          state=ad.getState();
          pin=ad.getPin();
          contact=ad.getContact();
          email=ad.getEmail();
    
%>
    <form method="post" action="Profile1.jsp">
        <p>Name:<input name="name" type="text" value="<%=name%>"/></p>
        <p>Address:<input name="address" type="text" value="<%=address%>"/></p>
        <p>City:<input name="city" type="text" value="<%=city%>"/></p>
        <p>State:<input name="state" type="text" value="<%=state%>"/></p>
        <p>Pin:<input name="pin" type="text" value="<%=pin%>"/></p>
        <p>Contact:<input name="contact" type="text" value="<%=contact%>"/></p>
        <p>Email:<input name="email" readonly type="text" value="<%=email%>"/></p>
        <p>
            <input type="submit" name="B1" value="Save changes"/>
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
    <p><a href="Userhome.jsp">B A C K</a></p>
    <%@include file="C4.jsp" %>