<%@include file="B1.jsp" %>
<div class="col-3">
    
</div>
<div class="col-6">
   
    <div class="Z1" style="alignment-adjust: central;">
        <div class="row" id="s1">
        <div class="col-6"></div>
        <div class="f1 m-lg-3 col-4"  >
        <form class="a" onSubmit="return A()" method="post" action="CheckLogin.jsp">
    
    <h3>Login Form</h3>
    <p>Email :<br>
        <input type="email" placeholder="Enter Email" id="txt1" name="T1" />
        <span id="ersp1"></span></p>
    
    
    <p style="margin-top: -10px; ">Password:<br>
        <input type="password" placeholder="Enter Password" id="txt2" name="T2" />
        <img src="boot/image/closeeye.png" id="img1" onClick="c()" width="20px" height="20px" style="margin-left: 190px; margin-top: -120px;"/>
        <span id="ersp2"></span>
    </p>
    <p>
        <a href="#">Forget Password</a>
    </p>
    <p>
        <input type="submit" name="A1" id="A1" value="Login" >
    </p>
    <p>
        Don't have an Account
        <a href="UserRegad.jsp">Register</a>
    </p>
</form>
        </div>
        <div class="col-4"></div>
        </div>
    </div>
   
    
</div>


 <script>
        function A() 
        {
            var t1,t2,er1,er2;
            t1=document.getElementById("txt1");
            t2=document.getElementById("txt2");
            er1=document.getElementById("ersp1");
            er2=document.getElementById("ersp2");
           var v1,v2;
           v1=t1.value;
           v2=t2.value;
           //clear old mesge
           er1.innerHTML="";
           er2.innerHTML="";
           
           
           if(v1==null || v1=="")
           {
               er1.innerHTML="Plz Enter Email";
               t1.focus();
               return false;
           }
           else if(v2==null ||v2=="")
           {
               er2.innerHTML="Plz Enter Password";
               t2.focus();
               return false;
           }
            
            
            
            
            
            
            
            
            
    }
    </script>
    
    <script>
function c()
{
	var mg,tv;
	mg=document.getElementById("img1");
	tv=document.getElementById("txt2");
	if(tv.type=="password")
	{
		tv.type="text";
		mg.src="boot/image/openeye.png";
	}
	else
	{
		tv.type="password";
		mg.src="boot/image/closeeye.png";
	}
}
</script>
<div class="col-3"></div>



<%@include file="B2.jsp" %>