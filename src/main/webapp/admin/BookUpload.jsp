<%@include file="B3.jsp" %>
<div class="row">
    <div class="col-4">
</div>
    <div class="col-4">
<h1>Add New Books</h1>

<form method="post" action="BookUpload1.jsp">
    <p>
        Name : <input type="text" placeholder="Enter Name" name="name" id="txt1" />
    </p>
     <p>
        Author : <input type="text" placeholder="Enter Author Name" name="author" id="txt2" />
    </p> 
    <p>
        Subject : <input type="text" placeholder="Enter Subject" name="subject" id="txt3" />
    </p>
     <p>
        Publisher : <input type="text" placeholder="Enter Publisher" name="publisher" id="txt4" />
    </p>
     <p>
        ISBN : <input type="text" placeholder="Enter ISBN" name="isbn" id="txt5" />
    </p>
     <p>
        Unit Price : <input type="text" placeholder="Enter Unite Price" name="price" id="txt6" />
    </p>
     <p>
         Description : 
         <textarea type="text" cols="40" rows="4" placeholder="Enter Description" name="desc" id="txt7" ></textarea>
    </p>
     <p>
        Quantity : <input type="text" placeholder="Enter Quantity" name="quantity" id="txt8" />
    </p>
     <p>
         <input type="submit"  name="B1" id="B1" value="submit" />
    </p>
    
    
    
    
    
    
    
    
</form>
    </div>
</div>






























<%@include file="B4.jsp" %>