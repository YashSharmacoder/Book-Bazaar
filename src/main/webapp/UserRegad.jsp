<%@include file="B1.jsp" %>
<section id="g1">
    
    <div class="row" id="s1">
        <div class="col-4"></div>
        <div class="f1 m-lg-3 col-4"  >
    <h1  >User Form</h1>
    <form onsubmit="return A()" method="post" action="UserRegad1.jsp"> 
        <p>Name : <input type="text" placeholder="Enter Name"  name="name" id="txt1"><span id="ersp1"></span></p>
        <p>Address : <input type="text" placeholder="Enter Address" name="address" id="txt2"><span id="ersp2"></span></p>
        <p>City : <input type="text" placeholder="Enter City" name="city" id="txt3"><span id="ersp3"></span></p>
        <p>State : <input type="text" placeholder="Enter State" name="state" id="txt4"><span id="ersp4"></span></p>
        <p>Pin : <input type="text" placeholder="Enter Pin" name="pin" id="txt5"><span id="ersp5"></span></p>
        <p>Contact : <input type="text" placeholder="Enter Contact" name="contact" id="txt6"><span id="ersp6"></span></p>
        <p>Email : <input type="text" placeholder="Enter Email" name="email" id="txt7"> <span id="ersp7"></span></p>
        <p>Password : <input type="password" placeholder="Enter Password" name="pass" id="txt8"> 
            <img src="boot/image/closeeye.png" id="img1" onClick="c()" width="15" height="15" style="margin-left: -30px;" />
            <span id="ersp8"></span></p>
        <p>Confirm Password : <input type="password" placeholder="Enter Confirm Password" name="cpass" id="txt9"> <span id="ersp9"></span></p>
        
        <button type="submit"><font size="4"> Register</font></button>
    </form>
    
    </div>
        <div class="col-4"></div>
    </div>
    
    <script>
        function A() 
        {
            var t1,t2,t3,t4,t5,t6,t7,t8,t9,er1,er2,er3,er4,er5,er6,er7,er8,er9;
            t1=document.getElementById("txt1");
            t2=document.getElementById("txt2");
            t3=document.getElementById("txt3");
            t4=document.getElementById("txt4");
            t5=document.getElementById("txt5");
            t6=document.getElementById("txt6");
            t7=document.getElementById("txt7");
            t8=document.getElementById("txt8");
            t9=document.getElementById("txt9")
            er1=document.getElementById("ersp1");
            er2=document.getElementById("ersp2");
            er3=document.getElementById("ersp3");
            er4=document.getElementById("ersp4");
            er5=document.getElementById("ersp5");
            er6=document.getElementById("ersp6");
            er7=document.getElementById("ersp7");
            er8=document.getElementById("ersp8");
            er9=document.getElementById("ersp9")
             var v1,v2,v3,v4,v5,v6,v7,v8;
            v1=t1.value;
            v2=t2.value;
            v3=t3.value;
            v4=t4.value;
            v5=t5.value;
            v6=t6.value;
            v7=t7.value;
            v8=t8.value;
            v9=t9.value;
            
            
            //clear old message
            er1.innerHTML="";
            er2.innerHTML="";
            er3.innerHTML="";
            er4.innerHTML="";
            er5.innerHTML="";
            er6.innerHTML="";
            er7.innerHTML="";
            er8.innerHTML="";
            er9.innerHTML="";
            if(v1==null || v1=="")
            {
                //alert("name")
                er1.innerHTML=" plz enter name";
                t1.focus();
                return false;
            }
            else if(check_alpha(v1)==false)
            {
                er1.innerHTML="Enter Valid Name";
                t1.select();
                return false;
            }
            else if(v2==null || v2=="")
            {
                er2.innerHTML="Enter Address";
                t2.focus();
                return false;
            }

            else if(v3==null || v3=="")
            {
                er3.innerHTML="Enter City";
                t3.focus();
                return false;
            }
            else if(v4==null || v4=="")
            {
                er4.innerHTML="Enter State";
                t4.focus();
                return false;
            }
            else if(v5==null || v5=="")
            {
                er6.innerHTML="Enter Pin";
                t5.focus();
                return false;
            }
          
             else if(v6==null || v6=="")
            {
                er5.innerHTML="Enter Number";
                t6.focus();
                return false;
            }
            else if (check_contact(v6)==false)
            {
                er6.innerHTML="valid number";
                t6.select();
                return false;
            }
            
            else if (check_number(v6)==false)
            {
                er5.innerHTML="only digits Allowed";
                t6.select();
                return false;
            }
            else if(v7==null || v7=="")
            {
                er7.innerHTML="Enter Email";
                t7.focus();
                return false;
            }
            else if(v8==null || v8=="")
            {
                er8.innerHTML="Enter password";
                t8.focus();
                return false;
            }
            
            else if(check_password(v8,v9)==false)
            {
                er8.innerHTML="password does not match";
                t8.select();
                return false;
            }
             else if(v9==null || v9=="")
            {
                er9.innerHTML="Enter Password ";
                t9.focus();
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
	tv=document.getElementById("txt7");
	if(tv.type=="password")
	{
		tv.type="text";
		mg.src="boot/image/closeeye.png";
	}
	else
	{
		tv.type="password";
		mg.src="boot/image/openeye.png";
	}
}
</script>
</section>
    
</body>
</html>

<%@include file="B2.jsp" %>
