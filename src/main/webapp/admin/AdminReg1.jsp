<jsp:useBean id="ad" class="books.Admin"/>
<jsp:setProperty property="*" name="ad"/>
<%@page import="java.sql.*" %>
<%@include file="B3.jsp" %>
<h1>Admin Registration</h1>
<%
    String msg=ad.admindata();
%>
    <h2><%=msg%></h2>
    <h3><a href="AdminReg.jsp">Continue</a></h3>
    <%@include file="B4.jsp" %>
