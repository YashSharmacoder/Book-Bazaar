<jsp:useBean id="ad" class="books.User"/>
<jsp:setProperty property="*" name="ad"/>
 <%@include file="C3.jsp" %>
<h1>Profile</h1>
<%
    String msg=ad.update();
%>
<h2><%=msg%></h2>
<h3><a href="Userhome.jsp">Continue</a></h3>
<%@include file="C4.jsp" %>
