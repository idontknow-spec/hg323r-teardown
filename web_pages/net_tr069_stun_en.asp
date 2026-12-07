<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<HTML>
<HEAD>
<TITLE>HG323R-ITMS SERVER</TITLE>
<META http-equiv=pragma content=no-cache>
<META http-equiv=cache-control content="no-cache, must-revalidate">
<META http-equiv=content-type content="text/html; charset=gbk">
<META http-equiv=content-script-type content=text/javascript>
<!--系统公共css-->
<STYLE type=text/css>
@import url(/style/default.css);
</STYLE>
<!--系统公共脚本-->
<SCRIPT language="javascript" src="common.js"></SCRIPT>
<SCRIPT language="javascript" type="text/javascript">

var configurable = 1;
var CwmpEnableFlag = 1;
var cwmpPageCtrl = 0;

/********************************************************************
**          on document load
********************************************************************/
function on_init()
{
/* Added by peichao for mission#00007764 */
	document.forms[0].acsCwmpFlag[1 - CwmpEnableFlag].checked = true;
	tr069Ply.style.display = CwmpEnableFlag==0 ? "none":"block";
/* End of mission#00007764 */

	if(configurable)
		return;

	for(var i=0; i<document.forms[0].length;i++)
		document.forms[0].elements[i].disabled = true;
}

function isValidPort(port) 
{
	var fromport = 0;
	var toport = 100;
	
	portrange = port.split(':');
	if (portrange.length < 1 || portrange.length > 2) {
		return false;
	}
	if (isNaN(portrange[0]))
		return false;
	fromport = parseInt(portrange[0]);
	
	if (portrange.length > 1) {
		if (isNaN(portrange[1]))
			return false;
			
		toport = parseInt(portrange[1]);
		
		if (toport <= fromport)
			return false;      
	}
	
	if (fromport < 1 || fromport > 65535 || toport < 1 || toport > 65535) {
		return false;
	}
	
	return true;
}

function isValidIPv4(ip) 
{
	return /^(?:25[0 - 5]|2[0 - 4][0 - 9]|[01]?[0 - 9][0 - 9]?)\.(?:25[0 - 5]|2[0 - 4][0 - 9]|[01]?[0 - 9][0 - 9]?)\.(?:25[0 - 5]|2[0 - 4][0 - 9]|[01]?[0 - 9][0 - 9]?)\.(?:25[0 - 5]|2[0 - 4][0 - 9]|[01]?[0 - 9][0 - 9]?)$/.test(ip);
}

function isValidDomain(url) 
{
	// 去除协议、端口号和路径
	const cleanedUrl = url.replace(/^[a-zA-Z]+:\/\/|:\d+|\/.*$/g, '').trim();

	if (isValidIPv4(cleanedUrl)) {
		return true;
	}

	// 验证是否为域名
	const specialChars = /[^\w.-]/;
	if (specialChars.test(cleanedUrl)) {
		return false;
	}
	const parts = cleanedUrl.split('.');
	if (parts.length < 2) {
		return false;
	}
	for (let part of parts) {
		if (part.length > 63 || part.startsWith('-') || part.endsWith('-')) {
			return false;
		}
	}
	return true;
}
/********************************************************************
**          on document submit
********************************************************************/
function on_submit(act) 
{
	with ( document.forms[0] ) 
	{
		action.value = act;
		if(act=="sv")
		{
			if (acsURL.value.length > 256) 
			{
				alert('The length of ACS URL (' + acsURL.value.length + ') is too long [1-256].');
				return false;
			}
			if(!sji_checkhttpurl(acsURL.value) && !isValidDomain(acsURL.value))
			{
				alert("ACS URL Illegal URL!");
				return false;
			}
			if(!isValidDomain(acsURL.value))
			{
				alert("ACS URL Illegal URL!");
				return false;
			}
			if(!sji_checknum(informInterval.value))
			{
				alert("Inform Interval Time Should be Ingeter!");
				return false;
			}
			if (acsUser.value.length > 256) 
			{
				alert('The length of ACS user name (' + acsUser.value.length + ') is too long [0-256].');
				return false;
			}
			if(isInvalidInput(acsUser.value))
			{
				alert("ACS Username Contains Illegal character, Try Again");
				return false;
			}      
			if (acsPwd.value.length > 256) 
			{
				alert('The length of sysName (' + acsPwd.value.length + ') is too long [0-256].');
				return false;
			}
			if(isInvalidInput(acsPwd.value))
			{
				alert("ACS Passwrod Contains Illegal character, Try Again!");
				return false;
			}      
			if (connReqUser.value.length > 256) 
			{
				alert('The length of connection request user name (' + connReqUser.value.length + ') is too long [0-256].');
				return false;
			}
			if(isInvalidInput(connReqUser.value))
			{
				alert("Connecton Request Username Contains Illegal character, Try Again!");
				return false;
			}
			if (connReqPwd.value.length > 256) 
			{
				alert('The length of connection request password (' + connReqPwd.value.length + ') is too long [0-256].');
				return false;
			}
			if(isInvalidInput(connReqPwd.value))
			{
				alert("Connecton Request Password Contains Illegal character, Try Again!");
				return false;
			}
			if(!(1 & cwmpPageCtrl) && (8 & cwmpPageCtrl))
			{
				document.forms[0].acsCwmpFlag[0].disabled = false;
				document.forms[0].acsCwmpFlag[1].disabled = false;
			}
			if(!(1 & cwmpPageCtrl) && (16 & cwmpPageCtrl))
			{
				document.forms[0].acsURL.disabled = false;
			}
			if(!(1 & cwmpPageCtrl) && (32 & cwmpPageCtrl))
			{
				document.forms[0].acsUser.disabled = false;
				document.forms[0].acsPwd.disabled = false;
			}
			if(!(1 & cwmpPageCtrl) && (64 & cwmpPageCtrl))
			{
				document.forms[0].stun_enable[0].disabled = false;
				document.forms[0].stun_enable[1].disabled = false;
				document.forms[0].stunsvraddr.disabled = false;
				document.forms[0].stunsvrport.disabled = false;
				document.forms[0].stunsvruname.disabled = false;
				document.forms[0].stunsvrupasswd.disabled = false;
			}
			applyTr069Config.value = "applyTr069Config";
			return true;
		}
	}

	return false;
}

/*
 * isCharUnsafe - test a character whether is unsafe
 * @c: character to test
 */
function isInvalidChar(c)
{
	var unsafeString = "\"\\`\,='\t";

	return unsafeString.indexOf(c) != -1 
		|| c.charCodeAt(0) <= 32 
		|| c.charCodeAt(0) >= 123;
}

/*
 * isIncludeInvalidChar - test a string whether includes invalid characters
 * @s: string to test
 */
function isInvalidInput(s) 
{
	var i;	

	for (i = 0; i < s.length; i++) {
		if (isInvalidChar(s.charAt(i)) == true)
			return true;
	}

	return false;
} 

function intervaldisable()
{
	document.forms[0].informInterval.disabled = true;
}

function intervalenable()
{
	document.forms[0].informInterval.disabled = false;
}

/* Added by peichao for mission#00007764 */
function tr069Disply()
{
	document.all.tr069Ply.style.display = document.all.acsCwmpFlag[1].checked ? "none":"block";
}
/* End of mission#00007764 */

function displayCtrl()
{
	if(1 & cwmpPageCtrl)
	{
		document.forms[0].acsCwmpFlag[0].disabled = true;
		document.forms[0].acsCwmpFlag[1].disabled = true;
		document.forms[0].acsURL.disabled = true;
		document.forms[0].acsUser.disabled = true;
		document.forms[0].acsPwd.disabled = true;
		document.forms[0].certauth[0].disabled = true;
		document.forms[0].certauth[1].disabled = true;
		document.forms[0].inform[0].disabled = true;
		document.forms[0].inform[1].disabled = true;
		document.forms[0].informInterval.disabled = true;
		document.forms[0].disconreqauth[0].disabled = true;
		document.forms[0].disconreqauth[1].disabled = true;
		document.forms[0].connReqUser.disabled = true;
		document.forms[0].connReqPwd.disabled = true;
		document.forms[0].stun_enable[0].disabled = true;
		document.forms[0].stun_enable[1].disabled = true;
		document.forms[0].stunsvraddr.disabled = true;
		document.forms[0].stunsvrport.disabled = true;
		document.forms[0].stunsvruname.disabled = true;
		document.forms[0].stunsvrupasswd.disabled = true;
		document.all.cwmpApply.style.display = "none";
	}

	if(2 & cwmpPageCtrl)
	{
		document.forms[0].acsUser.type = "password";
		document.forms[0].acsPwd.type = "password";
		document.forms[0].connReqUser.type = "password";
		document.forms[0].connReqPwd.type = "password";
		document.forms[0].stunsvruname.type = "password";
		document.forms[0].stunsvrupasswd.type = "password";
	}

	if(4 & cwmpPageCtrl)
	{
		document.forms[0].acsURL.type = "password";
	}
	if(8 & cwmpPageCtrl)
	{
		document.forms[0].acsCwmpFlag[0].disabled = true;
		document.forms[0].acsCwmpFlag[1].disabled = true;
	}
	if(16 & cwmpPageCtrl)
	{
		document.forms[0].acsURL.disabled = true;
	}
	if(32 & cwmpPageCtrl)
	{
		document.forms[0].acsUser.disabled = true;
		document.forms[0].acsPwd.disabled = true;
	}
	if(64 & cwmpPageCtrl)	//stun
	{
		document.forms[0].stun_enable[0].disabled = true;
		document.forms[0].stun_enable[1].disabled = true;
		document.forms[0].stunsvraddr.disabled = true;
		document.forms[0].stunsvrport.disabled = true;
		document.forms[0].stunsvruname.disabled = true;
		document.forms[0].stunsvrupasswd.disabled = true;
	}
}

</script>
   </head>
   <body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" onLoad='on_init()'>
     <div align="left" style="padding-left:20px; padding-top:10px">
      <blockquote>
         <form action=/boaform/admin/formTR069Config method="post">
           <b>TR-069 Client-Configuration<br>
            </b>
            <br>
           WAN Management (TR-069)ACS
           <br>
            <br>
    Click "Save/Apply" to Configure TR-069 Client Configuraton<br>
            <br>
            <br>
			<!--  Added by peichao for mission#00007764 -->
			<table border="0" cellpadding="0" cellspacing="0">
			<tr>
				<td width="200">Enable TR-069:</td>
				<td><input name='acsCwmpFlag' value='1' type='radio' onClick="tr069Disply()" >
				Enable</td>
				<td><input name='acsCwmpFlag' value='0' type='radio' onClick="tr069Disply()" >
				Disable</td>
			</tr>
			</table>
			<!--  End of mission#00007764 -->
             <br>
             <div id="tr069Ply"  style="display:none">
            <table border="0" cellpadding="0" cellspacing="0">
			   <tr>
                  <td>Server URL:</td>
                  <td><input type='text' name='acsURL' size="20" maxlength="256" value="http://acs.isp.example:7547"></td>
               </tr>
               <tr>
                  <td>Username:</td>
                  <td><input type='text' name='acsUser' size="20" maxlength="256" value="acs"></td>
               </tr>
               <tr>
                  <td>Passwrod:</td>
                  <td><input type='password' name='acsPwd' size="20" maxlength="256" value="acs-password"></td>
               </tr>
			   <tr>
                  <td width="80">Enable Certauth:</td>
                  <td><input name='certauth' value='1' type='radio'  >
          Yes</td>
                  <td><input name='certauth' value='0' type='radio' checked >
          No</td>
               </tr>
			   <tr>
                  <td width="80">Enable Interval:</td>
                  <td><input name='inform' value='1' type='radio' onClick="intervalenable()" checked >
          Enable</td>
                  <td><input name='inform' value='0' type='radio' onClick="intervaldisable()"  >
          Disable</td>		
               </tr>
               <tr>
                  <td width="200">Inform Interval Time:</td>
                  <td><input type='text' name='informInterval' size="20" maxlength="10" value="28800" >S</td>
               </tr>
            </table>
            <br>
            <table border="0" cellpadding="0" cellspacing="0">
            	<tr>
	                  <td width="80">Disable Connection Request Authentication:</td>
	                  <td><input name='disconreqauth' value='1' type='radio'  >Yes</td>
	                  <td><input name='disconreqauth' value='0' type='radio' checked >No</td>
               </tr>
               <tr>
                  <td width="200">Connection Request Username:</td>
                  <td><input type='text' name='connReqUser' size="20" maxlength="256" value="connreq-user"></td>
               </tr>
               <tr>
               <td>Connection Request Password:</td>
                  <td><input type='password' name='connReqPwd' size="20" maxlength="256" value="connreq-pass"></td>
               </tr>
            </table>
            <br>
            <table border="0" cellpadding="0" cellspacing="0">
				<tr>
			      <td width="200">STUN Connection</td>
			      <td><b></b></td>
			  	</tr>
			  	<tr>
			      <td width="200">STUN:</td>
			      <td>
			      <input type="radio" name=stun_enable value=0  checked >Disable&nbsp;&nbsp;
			      <input type="radio" name=stun_enable value=1   >Enable
			      </td>
			  	</tr>
				<tr>
			      <td width="200">Stun Server Addr</td>
			      <td><input type="text" name="stunsvraddr" size="20" maxlength="256" value=""></td>
			  	</tr>
			  	<tr>
			      <td width="200">Stun Server Port</b></td>
			      <td><input type="text" name="stunsvrport" size="20" maxlength="256" value="3478"></td>
			  	</tr>
			  	<tr>
			      <td width="200">Stun Server Name</b></td>
			      <td><input type="text" name="stunsvruname" size="20" maxlength="256" value=""></td>
			  	</tr>
			  	<tr>
			      <td width="200">Stun Server Passwd</b></td>
			      <td><input type="password" name="stunsvrupasswd" size="20" maxlength="256" value=""></td>
			  	</tr>
			</table>
            </div>
            <br>    
    <p > 
      <input type='submit' name="cwmpApply" onClick="return on_submit('sv')" value='Save/Apply'>
	  <input type="hidden" name="applyTr069Config" value="">
	  <input type="hidden" id="action" name="action" value="none">
	  <input type="hidden" name="submit-url" value="/net_tr069_stun_en.asp">
    </P>
        <input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
		</div>
      </blockquote>
      <script>
	  	displayCtrl();
	  </script>
   </body>

</html>
