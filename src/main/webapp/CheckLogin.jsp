<%@include file="A1.jsp" %>
<%@page import="books.Mylib"%>
<%@page import="java.sql.*"%>

<%
    String email,password;
    email=request.getParameter("T1");
    password=request.getParameter("T2");

    if(email==null || password==null)
    {
        response.sendRedirect("LoginForm.jsp");
    }
    
      
    Mylib obj=new Mylib();
    Connection cn=obj.createConnection();
    String sql="select * from logindata where username=? AND passwd=?";
    PreparedStatement p1=cn.prepareStatement(sql);
    
    p1.setString(1, email);
    p1.setString(2, password);
   
    ResultSet r1=p1.executeQuery();
    
    
    if(r1.next())
    {
        String e1=r1.getString("username");
        //fetch usertype 
        String ut=r1.getString("usertype");
        //create session
        session=request.getSession(true);  //true->create new session if does not exist
        session.setAttribute("email",e1);
        session.setAttribute("usertype",ut);
        //send to page
        
        if(ut.equalsIgnoreCase("admin"))
        {
            response.sendRedirect("admin/AdminHome.jsp");
        }
        else if(ut.equalsIgnoreCase("user"))
        {
            response.sendRedirect("User/Userhome.jsp");
        }
    }
    else
    {
        
        response.sendRedirect("LoginError.jsp");
    }
%>
<%@include file="A2.jsp" %>