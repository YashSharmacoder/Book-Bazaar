<jsp:useBean id="ad" class="books.Admin"/>
<jsp:setProperty property="*" name="ad"/>
 <%@include file="B3.jsp" %>
<h1>Profile</h1>
<%
    String msg=ad.update();
%>
<h2><%=msg%></h2>
<h3><a href="AdminHome.jsp">Continue</a></h3>
<%@include file="B4.jsp" %>
