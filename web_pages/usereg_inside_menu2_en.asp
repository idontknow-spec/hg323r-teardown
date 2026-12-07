<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<html>
<head>
<title>ChinaNet-LOID Registration</title>
<meta http-equiv=pragma content=no-cache>
<meta http-equiv=cache-control content="no-cache, must-revalidate">
<meta http-equiv=content-type content="text/html; charset=gbk">
<meta http-equiv=content-script-type content=text/javascript>
<!--系统公共css-->
<style type=text/css>
@import url(/style/default.css);
</style>
<style>
tr {height: 16px;}
</style>
<!--系统公共脚本-->
<script language="javascript" src="/common.js"></script>
<script language="javascript" type="text/javascript">

var over;
var gponsn;
var snpassword;
var registered = 0;
var btn_disabled = 0;
over = 0;
registered = 0;
gponsn = "GPON00431FC8";
snpassword = "1234567890";
provinceType = 0;


/********************************************************************
**          on document load
********************************************************************/
function on_init()
{
	if (over == 1) {
		document.getElementById("normaldisplay").style.display = "none";
		document.getElementById("errordisplay").style.display = "block";
		document.getElementById("over_msg").style.display = "block";
	} else {
		document.getElementById("normaldisplay").style.display = "block";
		document.getElementById("errordisplay").style.display = "none";
		document.getElementById("gponsn").value = gponsn;
        /*Add by fyy for mission#00018205*/ 
        document.getElementById("gponsnvendor").value = splitString(gponsn,0, 4);
        document.getElementById("gponsnmac").value = splitString(gponsn,4, 8);
        /*End of Add*/
		document.getElementById("snpassword").value = snpassword;
	}

	if (window.top != window.self) {
		// in a frame
		//document.getElementById("back").style.display = "none";
		document.getElementById("back_error").style.display = "none";
	} else {
		// the topmost frame
		//document.getElementById("back").style.display = "block";
		document.getElementById("back_error").style.display = "block";
	}

	if(btn_disabled)
	{
		document.getElementById("gponsn").disabled = true;
        /*Add by fyy for mission#00018205*/ 
        document.getElementById("gponsnvendor").disabled = true;
        document.getElementById("gponsnmac").disabled = true;
        /*End of Add*/
		document.getElementById("snpassword").disabled = true;
		document.getElementById("regbutton").disabled = true;
		document.getElementById("reset_btn").disabled = true;
	}
}


function reset_para()
{
	document.getElementById("gponsn").value = gponsn;
    /*Add by fyy for mission#00018205*/ 
    document.getElementById("gponsnvendor").value = splitString(gponsn,0, 4);
    document.getElementById("gponsnmac").value = splitString(gponsn,4, 8);
    /*End of Add*/
	document.getElementById("snpassword").value = snpassword;
}

/********************************************************************
**          on document submit
********************************************************************/
function on_submit() 
{
    /*Add by fyy for mission#00018205*/ 
    document.getElementById("gponsn").value = strcatString(document.getElementById("gponsnvendor").value, document.getElementById("gponsnmac").value);
    /*End of Add*/
	var gponsn = document.getElementById("gponsn");
	var snpassword = document.getElementById("snpassword");
	var regbutton = document.getElementById("regbutton");

	if (sji_checkpppacc(snpassword.value, 1, 11) == false) {
		snpassword.focus();
		alert("PonPwd Config\"" + snpassword.value + "\"contains invalid characters or the length of it is not between 1-24 bytes, please re-enter! ");
		return false;
	}
	if (sji_checkpppacc(gponsn.value, 1, 13) == false) {
		gponsn.focus();
		alert("PonPwd Config\"" + snpassword.value + "\"contains invalid characters or the length of it is not between 1-24 bytes, please re-enter! ");

		return false;
	}
	regbutton.disabled = true;

	return true;
}

function display_psd_btn()
{
	document.forms[0].snpassword.type = "text";
}

</script>

</head>
<!-------------------------------------------------------------------------------------->
<!--主页代码-->

   

<body topmargin="0" bgcolor="E0E0E0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" onLoad="on_init()">
				  
	  <div align="left" style="padding-left:20px; padding-top:10px">
		<form id="form" action="/boaform/formUserReg_inside_menu2" method="post" onsubmit="return on_submit()">
			<!--<p align="center"><font size="+2"><b>逻辑ID注册</b></font></p><br><br> -->
				<div id="errordisplay">
				  <table height="200" cellspacing="0" cellpadding="0" border="0">
						<tr>
							<td>
							<span id="over_msg" style="display: none">Retry times is exceeded. Please dial 10000 to contact supporter</span>
							</td>
						</tr>
				   </table>
				   <table border="0" cellpadding="1" cellspacing="0">
					<tr>
					<td  id="back_error"><input type="button" value="Back to Login page" onClick="location.href='/admin/login.asp';" style="width:80px; border-style:groove; font-weight:bold "></td>&nbsp;&nbsp;
					</tr>
				   </table>
				</div>
			
				<div  id="normaldisplay">
				<label align="left">PW Configuration<br>	
				  <b> PonPwd Config is used for new device registering and configuring. Please don't modify it. If it is changed and services work abnormally, please reboot the gateway.<br>
				  </label>	

					<table cellspacing="0" cellpadding="0"  border="0"><tr nowrap><td width=40%>GPON SN:</td><td><input type="text" id="gponsnvendor" name="gponsnvendor" maxlength="4" size="4" style="width:50px " >+<input type="text" id="gponsnmac" name="gponsnmac" maxlength="8" size="8" style="width:85px "  disabled><input type="hidden" id="gponsn" name="gponsn" maxlength="24" size="24"></td></tr><br><tr nowrap><td width=40%>PonPwd:</td><td><input type="password" id="snpassword" name="snpassword" maxlength="24" size="24" style="width:150px " ><input type="button" value="show" name="dsp_psd" onClick="display_psd_btn()"></td></tr></table><br><table border="0" cellpadding="1" cellspacing="0"><tr><td><input type="submit" id="regbutton" name="regbutton" value="OK" style="width:80px; border-style:groove; font-weight:bold " ></td><td id="reset"><input type="button" value="Reset" onClick="reset_loid();" style="width:80px; border-style:groove; font-weight:bold " ></td></tr></table>
				  </b>
				</div>
			<br>
			
			<input type="hidden" name="submit-url" value="/usereg_inside_menu2_en.asp">
		<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
	</DIV>

</body>
</html>



