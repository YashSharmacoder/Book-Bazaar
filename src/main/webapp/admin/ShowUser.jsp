<%@page import="java.sql.*"%>
<%@page import="java.util.ArrayList" %>
<%@page import="books.User"%>
<%@include file="B3.jsp" %>
<div class="f1">
     <div class="row" id="s1">
        <div class="col-3"></div>
        <div class="f1 m-lg-3 col-6"  >
<h1>Student Details</h1>
<% 
     int count=0;
    ArrayList<User> data=User.fetchAll();
    for(int i=0;i<data.size();i++)
    {
        count++;
        User ad=data.get(i);
        String name,address,contact,city,state,pin,email;
        name=ad.getName();
        address=ad.getAddress();
        contact=ad.getContact();
        city=ad.getCity();
        state=ad.getState();
        pin=ad.getPin();
        email=ad.getEmail();
        
%>
<div style="width:1000px; height:auto; float:left">
    <div style="width:500px; height:auto; float:left">
        <h3><%= name %></h3>
        <p>
            Address : <%= address %><br/>
            City : <%= city %><br/>
            City : <%= state %><br/>
            State :  <%= contact %><br/>
            Pin : <%= pin %><br>
            Contact : <%= contact %><br>
            Email :  <%= email %><br/>
        </p>
         </div>
<div style="width:500px; height:auto; float:right;">
<%
    String photo=ad.getPhoto(email);
    if(photo.equalsIgnoreCase("nophoto"))
    {
%>
<form method="post" enctype="multipart/form-data" action="UploadadPhoto.jsp?email=<%= email %>" >
<p>Photo <label for="F1"></label><input type="file" name="F1" id="F1" /></p>
<p><input type="submit" name="B1" id="B1" value="Upload Photo" /></p>
</form>
<%
     }
     else
     {
%>
    
     <img src="photo/<%= photo %>" width="150" height="150" />
</div>

        
        <%
    }
}
%>

</div>
</div>
<h2 style="text-align: center;">Total number of records : <%= count %></h2>
<div class="col-3"></div>
     </div>


<%@include file="B4.jsp" %>