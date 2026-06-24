<%@page import="java.util.ArrayList" %>
<%@page import="books.Admin"%>
<%@page import="java.sql.*"%>
<%@include file="B3.jsp" %>
<div class="f1">
    <div class="row">
    <div class="col-4">
</div>
    <div class="col-4">

<h1>Admin Details</h1>
<%      
    int count=0;
    ArrayList<Admin> data=Admin.fetchAll();
    for(int i=0;i<data.size();i++)
    {
        count++;
        Admin ad=data.get(i);
        String name,address,contact,email;
        name=ad.getName();
        address=ad.getAddress();
        contact=ad.getContact();
        email=ad.getEmail();
 %>
 <div style="width: 500; height:auto; float: left">
        <h3><%= name %></h3>
        <p>
            Address : <%= address %><br/>
            Contact Number :  <%= contact %><br/>
            Email :  <%= email %><br/>
        </p>
   </div>
    <%
    
    String photo=ad.getPhoto(e1);
    if(photo.equalsIgnoreCase("nophoto"))
    {
%>
<form method="post" enctype="multipart/form-data" action="UploadadminPhoto.jsp" >
<p>Photo <label for="F1"></label><input type="file" name="F1" id="F1" /></p>
<p><input type="submit" name="B1" id="B1" value="Upload Photo" /></p>
</form>
<%
     }
     else
     {
%>
        <div style="width: 100; height:200; float: right ;margin-top: 30px;">

     <img src="photo/<%= photo %>" width="110" height="110" />
        </div>
              
        
        <%
    }
    }

%>



</div>
<h2>Total number of records : <%= count %></h2>
    </div>
    <div class="col-4"></div>
</div>
<%@include file="B4.jsp" %>