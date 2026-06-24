<%@page import="books.Admin"%>


<%@include file="B3.jsp" %>
<div class="row">
    <div class="col-4"></div>
    <div class="col-4">
<%  
    Admin ad=Admin.fetchOne(e1);
    if(ad!=null)
   {
          String name,address,contact,email;
          name=ad.getName();
          address=ad.getAddress();
          contact=ad.getContact();
          email=ad.getEmail();
%>
  <div style="width: 500; height:auto; float: left">
        <h2><%= name %></h2>
    
    <p>
        Address : <%=address%><br>
        Contact :  <%=contact%><br>
        Email :  <%= e1 %>
    <p> 
        <a href="Profile.jsp" style="color: #007bff">
        <button>Change</button>
        </a>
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
        <div style="width: 500; height:auto; float: right">

            <img src="photo/<%= photo %>" width="100" height="100" style="margin-top: 40px;" />
        </div>
        
        <%
        }
   }
   
     else
        {
            %>
            <h3>No Data Found</h3>
            
        
        
      <%
        }
        %>
</div>
        <div class="col-4"></div> 
</div>

<%@include file="B4.jsp" %>