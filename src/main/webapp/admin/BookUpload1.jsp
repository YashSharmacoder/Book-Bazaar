<jsp:useBean id="bk" class="books.Book"/>
<jsp:setProperty property="*" name="bk"/>
<%@include file="B3.jsp" %>
<%@page import="java.sql.*" %>

<h1>Add New Books Status</h1>
<%
   String msg=bk.upload();
%> 
<h3>
    <%=msg%>
</h3>
<p>
    <a href="BookUpload.jsp">Add More</a>
</p>
 <%@include file="B4.jsp" %>