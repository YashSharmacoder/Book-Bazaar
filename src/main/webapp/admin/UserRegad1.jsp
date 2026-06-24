<jsp:useBean id="us" class="books.User"/>
<jsp:setProperty property="*" name="us"/>
<%@page import="java.sql.*"%>
<%@include file="B3.jsp" %>

<div class="f1">
<h1>User Form</h1>
<% 
     String user="user";
     String msg=us.userdata(user);
%>

<h2>
    <%= msg %>
</h2>
<h3>
    <a href="UserRegad.jsp">Register More</a>
</h3>
</div>

    <%@include file="B4.jsp" %>