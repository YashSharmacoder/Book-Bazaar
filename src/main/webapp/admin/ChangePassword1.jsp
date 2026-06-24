<jsp:useBean id="ad" class="books.Admin"/>
<jsp:setProperty property="*" name="ad"/>
<%@page import="java.sql.*"%>
<%@include file="B3.jsp" %>
<div class="f1">
    <h1>Change Password</h1>
    
    <%
        String npass=request.getParameter("npass");
        String msg=ad.Changepass(e1, npass);
 %>
    <h2>
        <%= msg  %>
    </h2>
    
    <h3>
        <a href="AdminHome.jsp">Continue</a>
        
    </h3>
</div>
    
    <%@include file="B4.jsp" %>
    
        