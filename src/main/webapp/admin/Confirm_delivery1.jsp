<%@include file="B3.jsp"%>
<jsp:useBean id="cd" class="books.Cart"/>
<jsp:setProperty property="*" name="cd"/>
<%
       
        String msg=cd.del();
 %>
  <%=msg%>
  <h3><a href="Confirm_delivery.jsp">Continue</a></h3>
  <%@include file="B4.jsp"%>


