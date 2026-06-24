 <%
        String e1="",ut="";
        
        
        //check existing session
        session=request.getSession(false);
        if(session==null)
        {
            
            response.sendRedirect("../AuthError.jsp");
        }
        else
        {
            try
            {
                e1=session.getAttribute("email").toString();
                ut=session.getAttribute("usertype").toString();
                if(ut.equalsIgnoreCase("user")==false)
                {
                    response.sendRedirect("../AuthError.jsp");
                    
                }
            }
            catch(NullPointerException e)
                {
                    response.sendRedirect("../AuthError.jsp"); 
                }
        }
        
       
        
%>


 <li class="nav-item">
           <a class="nav-link" href="cart.jsp">MyCart</a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="show_book.jsp">Showbook</a>
        </li>
         <li class="nav-item">
             <a class="nav-link" href="order.jsp">MyOrder</a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="my_acc.jsp">MyAccount</a>
        </li>
         
        
        
        
        <li class="nav-item">
            <a class="nav-link" href="../LogOut.jsp">LogOut</a>
        </li>
      </ul>
