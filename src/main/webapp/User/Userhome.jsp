<%@page import="books.User"%>
<%@include file="C3.jsp"%>
<div class="f1">
<%  
    User ad=User.fetchOne(e1);
    if(ad!=null)
   {
          String name,address,contact,email,state,pin,city;
          name=ad.getName();
          address=ad.getAddress();
          city=ad.getCity();
          state=ad.getState();
          pin=ad.getPin();
          contact=ad.getContact();
          email=ad.getEmail();
%>
  
        <h2><%= name %></h2>
    
    <p>
        Address : <%=address%><br>
        City:<%=city%><br>
        State:<%=state%><br>
        Pin:<%=pin%><br>
        Contact :  <%=contact%><br>
        Email :  <%= e1 %>
    <p> 
        <a href="Profile.jsp" style="color: #007bff">
        <button>Change</button>
        </a>
     
  
        <%
        }
        else
        {
            %>
            <h3>No Data Found</h3>
            <%
        }
        %>
        <p><a href="ChangePassword.jsp">Change Password</a></p>
        </div>


<%@include file="C4.jsp"%>
