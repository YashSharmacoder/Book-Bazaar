<jsp:useBean id="bk" class="books.Book"/>
<jsp:setProperty property="*" name="bk"/>
<%@include file="B3.jsp" %>
<h3>Delete your book details</h3>
<%
    String msg=bk.delete(bk.getBid());
%>
<h3><%=msg%></h3>
<%@include file="B4.jsp" %>