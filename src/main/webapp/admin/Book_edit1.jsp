<jsp:useBean id="bk" class="books.Book"/>
<jsp:setProperty property="*" name="bk"/>
<%@include file="B3.jsp" %>
<%
  
    String msg=bk.update();
%>
<h3><%=msg%></h3>
<%@include file="B4.jsp" %>