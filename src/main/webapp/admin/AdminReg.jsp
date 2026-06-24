<html>

<head>
    
    <title>Register Now</title>
    <%@include file="B3.jsp" %>
   
</head>
<body>
    <div class="row">
        <div class="col-4"></div>
        <div class="col-4">
    <h1>Admin Registration</h1>
    <form  onsubmit="return A()" method="post" action="AdminReg1.jsp"> 
        <p>Name : <input  placeholder="Enter Name" type="text" name="name" id="txt1"><span id="ersp1"></span></p>
        <p>Address : <input placeholder="Enter Address" type="text" name="address" id="txt2"><span id="ersp2"></span></p>
        <p>Contact : <input type="text" placeholder="Enter Contact" name="contact" id="txt3"><span id="ersp3"></span></p>
        <p>Email : <input type="text" placeholder="Enter Email" name="email" id="txt4"><span id="ersp4"></span></p>
        <p>Password : <input type="password" placeholder="Enter password" name="pass" id="txt5">
            <img src="../boot/image/closeeye.png" id="img1" onClick="c()" width="20px" height="20px" style="margin-left: -30px"/>
        <span id="ersp5"></span>
        </p>
        
        <p>Confirm password : <input type="password" placeholder="Enter Confirm password" name="cpass" id="txt6"> <span id="ersp6"></span></p>
        <button type="submit"> Register</button>
    </form>
    </div>
   
    

    <script>
        function A() 
        {
            var t1,t2,t3,t4,t5,t6,er1,er2,er3,er4,er5,er6;
            t1=document.getElementById("txt1");
            t2=document.getElementById("txt2");
            t3=document.getElementById("txt3");
            t4=document.getElementById("txt4");
            t5=document.getElementById("txt5");
            t6=document.getElementById("txt6");
            er1=document.getElementById("ersp1");
            er2=document.getElementById("ersp2");
            er3=document.getElementById("ersp3");
            er4=document.getElementById("ersp4");
            er5=document.getElementById("ersp5");
            er6=document.getElementById("ersp6");
           
           
             var v1,v2,v3,v4,v5,v6;
            v1=t1.value;
            v2=t2.value;
            v3=t3.value;
            v4=t4.value;
            v5=t5.value;
            v6=t6.value;
            //clear old message
            er1.innerHTML="";
            er2.innerHTML="";
            er3.innerHTML="";
            er4.innerHTML="";
            er5.innerHTML="";
            er6.innerHTML="";
           
           
            if(v1==null || v1=="")
            {
                //alert("name")
                er1.innerHTML=" plz enter name";
                t1.focus();
                return false;
            }
            else if(check_alpha(v1)==false)
            {
                er1.innerHTML="Enter valid name";
                t1.select();
                return false;
            }
            else if(v2==null || v2=="")
            {
                er2.innerHTML="Enter valid address";
                t2.focus();
                return false;
            }

            else if(v3==null || v3=="")
            {
                er3.innerHTML="Enter number";
                t3.focus();
                return false;
            }
            else if(check_contact(v3)==false)
            {
                er3.innerHTML="only 10 digit allowed";
                t3.select();
                return false;
            }
            else if (check_number(v3)==false)
            {
                er3.innerHTML="only digits Allowed";
                t3.select();
                return false;
            }
            else if(v4==null || v4=="")
            {
                er4.innerHTML="Enter Email";
                t4.focus();
                return false;
            }
            else if(v5==null || v5=="")
            {
                er5.innerHTML="Enter password";
                t5.focus();
                return false;
            }
            else if(v6==null || v6=="")
            {
                er6.innerHTML="Enter Password";
                t6.focus();
                return false;
            }
            else if(check_password(v5,v6)==false)
            {
                er6.innerHTML="password does not match";
                t6.select();
                return false;
            }
            
           
           
            
        }

        function check_alpha(q)
            {
                var f=true;       //function for valid name
                var n=q.length;
                for(var i=0;i<n;i++)
                {
                    var ch=q.charAt(i); //fetch character from index i
                    if(ch>='A' && ch<='Z' || ch>='a' && ch<='z' || ch==' ')
                    {
                        f=true;
                    }
                    else
                    {
                        f=false;
                        break;
                    }
                }
                return f;
            }
        function check_number(q) 
        {
            var f=true;
            var n=q.length;
            for(var i=0;i<n;i++)
            {
                var ch=q.charAt(i);      //function for taking entry of only digits from 0 to 9
                if(ch>='0' && ch<='9')
                {
                    f=true;
                }
                else
                {
                    f=false;
                    break;
                }
            }
            return f;
            
        }
        function check_contact(v3) 
        {
            if(v3<6000000000 || v3>9999999999)     //function for valid 10 digit number
                {
                    return false;
                }
            else
            {
                return true;
            }
            
        }
        function check_password(q,r) 
        {
            if(q!=r)                   //function for matching password
            {
                return false;
            }
            else
            {
                return true;
            }
            
        }

    </script>
      <script>
function c()
{
	var mg,tv;
	mg=document.getElementById("img1");
	tv=document.getElementById("txt5");
	if(tv.type=="password")
	{
		tv.type="text";
		mg.src="../boot/image/openeye.png";
	}
	else
	{
		tv.type="password";
		mg.src="../boot/image/closeeye.png";
	}
}
</script>
<div class="col-4"></div>
</div>
    
</body>
</html>
<%@include file="B4.jsp" %>