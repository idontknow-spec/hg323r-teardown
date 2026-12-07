<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<HTML>
<HEAD>
<TITLE>DHCP Server Setup</TITLE>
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
<script type="text/javascript" src="share.js"></script>
<STYLE type=text/css>
@import url(/style/default.css);
</STYLE>

<SCRIPT language="javascript" type="text/javascript">

var UserInfo = 1;
var PageCtrlLimit = 0;

function check_user_page_ctrl()
{
	if(UserInfo==0 && PageCtrlLimit==1)
	{
		for(var i=0; i<document.forms[0].length;i++)
		{
			if(document.forms[0].elements[i].name != "lkname")
				document.forms[0].elements[i].disabled = true;
		}
	}
}

function showDhcpv6Svr(ip)
{
	var html;
	
	if (document.dhcpd.dhcpdenable[0].checked == true)
		document.getElementById('displayDhcpSvr').innerHTML=
			'<input type="submit" value="Save/Apply" name="save">&nbsp;&nbsp;';
	else if (document.dhcpd.dhcpdenable[1].checked == true)
		document.getElementById('displayDhcpSvr').innerHTML=
			'<table border=0 width="500" cellspacing=4 cellpadding=0>'+
			'<tr><b>DHCPv6 Relay Configuraton</b></tr>'+			
			'<tr><hr size=1 noshade align=top></tr>'+
			'</table>'+			
			'<table border=0 width="500" cellspacing=4 cellpadding=0>'+
			   '<tr>'+
      			       '<td width="30%">Upper Interface:</td>'+
                               '<td width="35%">'+
      	                           '<select name="upper_if">'+
      	                           '<option value=65536>1_TR069_INTERNET_R_VID_140</option>'+    	                           
      	                           '</select>'+     	
                               '</td>'+
                           '</tr>'+			   
			'</table>'+			
			'<input type="submit" value="Save/Apply" name="save">&nbsp;&nbsp;';
		
	else if (document.dhcpd.dhcpdenable[2].checked == true) {
		html=
			'<table border=0 width="500" cellspacing=4 cellpadding=0>'+
			'<tr><b>Manul DHCPv6 Server</b></tr>'+					
		 	'</table>'+
			'<table border=0 width="500" cellspacing=4 cellpadding=0>';
		html+='<tr>'+
				'<td width="30%">IP Pool Range start:</td>'+
				'<td width="70%"><input type="text" name="dhcpRangeStart" size=40 maxlength=39 value="3ffe:501:ffff:100::10">&nbsp;</td>'+
				'</tr>';		
		html+='<tr>'+
				'<td width="30%">IP Pool Range end:</td>'+
				'<td width="70%"><input type="text" name="dhcpRangeEnd" size=40 maxlength=39 value="3ffe:501:ffff:100::11">&nbsp;</td>'+
				'</tr>';		
		html += '<tr>'+
			'<td width="30%">Prefix Length:</td>'+
			'<td width="70%">'+
			'<input type="text" name="prefix_len" size=10 maxlength=3 value="64">'+
			'</td>'+
			'</tr>';
		html += '<tr>'+
			'<td width="30%">Default Lifetime:</td>'+
			'<td width="70%">'+
			'<input type="text" name="Dltime" size=10 maxlength=9 value="20000"> seconds'+
			'</td>'+
			'</tr>'+
			'<tr>'+
			'<td width="30%">Preferred Lifetime:</td>'+
			'<td width="70%">'+
			'<input type="text" name="PFtime" size=10 maxlength=9 value="10000"> seconds'+
			'</td>'+
			'</tr>'+
			'<tr>'+
			'<td width="30%">Renew Time:</td>'+
			'<td width="70%">'+
			'<input type="text" name="RNtime" size=10 maxlength=9 value="5000"> seconds'+
			'</td>'+
			'</tr>'+
			'<tr>'+
			'<td width="30%">Rebind Time:</td>'+
			'<td width="70%">'+
			'<input type="text" name="RBtime" size=10 maxlength=9 value="16000"> seconds'+
			'</td>'+
			'</tr>'+
			'<tr>'+
			'<td width="30%">Client DUID:</td>'+
			'<td width="70%">'+
			'<input type="text" name="clientID" size=42 maxlength=41 value="00:01:00:01:00:04:93:e0:00:00:00:00:a2:a2">'+
			'</td>'+
			'</tr>'+							
			'</table>'+
			'<input type="submit" value="Save/Apply" name="save" onClick="return saveChanges()">&nbsp;&nbsp;'+
			
			'<tr><hr size=1 noshade align=top></tr>'+
			'<tr>'+
				'<td><b>domain:</b></td>'+
				'<td><input type="text" name="domainStr" size="15" maxlength="50">&nbsp;&nbsp;</td>'+
				'<td><input type="submit" value="Add" name="addDomain">&nbsp;&nbsp;</td>'+
			'</tr>'+ 
			'<br>'+
			'<br>'+
			'<table border=0 width="300" cellspacing=4 cellpadding=0>'+
			'<tr>Domain Search Table:</tr>'+
			
			'</table>'+
			'<br>'+	
			'<input type="submit" value="Delete" name="delDomain">&nbsp;&nbsp;'+
			'<input type="submit" value="Delete All" name="delAllDomain">&nbsp;&nbsp;&nbsp;'+
			 
			'<br>'+
			'<br>'+	
			'<tr><hr size=1 noshade align=top></tr>'+
			
			'<tr>'+
				'<td><b>DNS Server Address:</b></td>'+
				'<td><input type="text" name="nameServerIP" size="15" maxlength="40">&nbsp;&nbsp;</td>'+
				'<td><input type="submit" value="Add" name="addNameServer">&nbsp;&nbsp;</td>'+
			'</tr>'+ 
			'<br>'+
			'<br>'+
			'<table border=0 width="300" cellspacing=4 cellpadding=0>'+
			'<tr>Name Server Table:</tr>'+
			
			'</table>'+
			'<br>'+	
			'<input type="submit" value="Delete" name="delNameServer">&nbsp;&nbsp;'+
			'<input type="submit" value="Delete All" name="delAllNameServer">&nbsp;&nbsp;&nbsp;';
		
		document.getElementById('displayDhcpSvr').innerHTML=html;		
	}
	else if (document.dhcpd.dhcpdenable[3].checked == true){
/*		document.getElementById('displayDhcpSvr').innerHTML=
			'<tr>'+
			    '<b>Auto Configure DHCPv6 Server.'+
			'</tr><br>'+
			'<input type="submit" value="Save/Apply" name="save">&nbsp;&nbsp;';
*/

	html=
			'<table border=0 width="500" cellspacing=4 cellpadding=0>'+
			'<tr><b>DHCPv6 Server</b></tr>'+					
		 	'</table>'+
			'<table border=0 width="500" cellspacing=4 cellpadding=0>';
		html+='<tr>'+
				'<td width="30%">Start IP Addr:</td>'+
				'<td width="70%"><input type="text" name="dhcpRangeStart" size=20 maxlength=19 value="1:1:1:1">&nbsp;(IP Addr last 64 bits)</td>'+
				'</tr>';		
		html+='<tr>'+
				'<td width="30%">End IP Addr:</td>'+
				'<td width="70%"><input type="text" name="dhcpRangeEnd" size=20 maxlength=19 value="2:2:2:2">&nbsp;(IP Addr last 64 bits)</td>'+
				'</tr>'+
		/* Add by jzh for mission#0007471*/
				'<tr>'+
				'<td width="30%">Valid Lifetime:</td>'+
				'<td width="70%"><input type="text" name="Dltime" size=20 maxlength=19 value="20000"> &nbsp; seconds </td>'+
				'</tr>'+
				
				'<tr>'+
				'<td width="30%">Preferred Lifetime:</td>'+
				'<td width="70%">'+
				'<input type="text" name="PFtime" size=20 maxlength=19 value="10000"> &nbsp; seconds'+
				'</td>'+
				'</tr>'+
		/* End of mission#0007471 */
			'</table>'+
			'<input type="submit" value="Save/Apply" name="save" onClick="return saveChanges()">&nbsp;&nbsp;';
			
		
		document.getElementById('displayDhcpSvr').innerHTML=html;		
    }
}

function checkDigitRange_leaseTime(str, min)
{
  d = parseInt(str, 10);
  if ( d < min || d == 0)
      	return false;
  return true;
}

function validateKey_leasetime(str)
{
   for (var i=0; i<str.length; i++) {
    if ( (str.charAt(i) >= '0' && str.charAt(i) <= '9') ||
    		(str.charAt(i) == '-' ) )
			continue;
	return 0;
  }
  return 1;
}


function saveChanges()
{
	if (document.dhcpd.dhcpRangeStart.value =="") {
		alert("prefix cannot be empty! Format is IPV6 address. For example: 2000:0200::");
		document.dhcpd.dhcpRangeStart.value = document.dhcpd.dhcpRangeStart.defaultValue;
		document.dhcpd.dhcpRangeStart.focus();
		return false;
	} else {
		if ( validateKeyV6IP(document.dhcpd.dhcpRangeStart.value) == 0) {
			alert("Invalid prefix!");	
			document.dhcpd.dhcpRangeStart.focus();
			return false;
		}
	}
	
	
	if (document.dhcpd.dhcpRangeEnd.value =="") {
		alert("End IP address cannot be empty! Format is IPV6 address. For example: 2000:0200::20");
		document.dhcpd.dhcpRangeEnd.value = document.dhcpd.dhcpRangeEnd.defaultValue;
		document.dhcpd.dhcpRangeEnd.focus();
		return false;
	} else {
		if ( validateKeyV6IP(document.dhcpd.dhcpRangeEnd.value) == 0) {
			alert("Invalid End IP!");	
			document.dhcpd.dhcpRangeEnd.focus();
			return false;
		}
	}
	
/*
	if ( document.dhcpd.prefix_len.value=="") {
		alert("Please input IP prefix length.");
		document.dhcpd.prefix_len.focus();
		return false;
	}
	if ( document.dhcpd.Dltime.value=="") {
		alert("Please input dhcp default lease time.");
		document.dhcpd.Dltime.focus();
		return false;
	}
	if ( validateKey_leasetime( document.dhcpd.Dltime.value ) == 0 ) {
		alert("Invalid DHCP Server default lease time number.");
		document.dhcpd.Dltime.value = document.dhcpd.Dltime.defaultValue;
		document.dhcpd.Dltime.focus();
		return false;
	}
	if ( !checkDigitRange_leaseTime(document.dhcpd.Dltime.value, 0) ) {
	  	alert('Invalid DHCP Server default lease time.');
		document.dhcpd.Dltime.value = document.dhcpd.Dltime.defaultValue;
		document.dhcpd.Dltime.focus();
		return false;
	}	 	
	
	if ( document.dhcpd.PFtime.value=="") {
		alert("Please input dhcp Prefered-lifetime.");
		document.dhcpd.PFtime.focus();
		return false;
	}
	if ( validateKey_leasetime( document.dhcpd.PFtime.value ) == 0 ) {
		alert("Invalid DHCP Server Prefered-lifetime number.");
		document.dhcpd.PFtime.value = document.dhcpd.PFtime.defaultValue;
		document.dhcpd.PFtime.focus();
		return false;
	}
	if ( !checkDigitRange_leaseTime(document.dhcpd.PFtime.value, 0) ) {
	  	alert('Invalid DHCP Server Prefered-lifetime.');
		document.dhcpd.PFtime.value = document.dhcpd.PFtime.defaultValue;
		document.dhcpd.PFtime.focus();
		return false;
	}
	if ( document.dhcpd.RNtime.value=="") {
		alert("Please input dhcp Renew Time.");
		document.dhcpd.RNtime.focus();
		return false;
	}
	if ( document.dhcpd.RBtime.value=="") {
		alert("Please input dhcp Rebind Time.");
		document.dhcpd.RBtime.focus();
		return false;
	}
	if ( document.dhcpd.clientID.value=="") {
		alert("Please input dhcp Client OUID.");
		document.dhcpd.clientID.focus();
		return false;
	}
*/	
	return true;
}

function enabledhcpd()
{
	document.dhcpd.dhcpdenable[2].checked = true;
	//ip = ShowIP(document.dhcpd.lan_ip.value);
	showDhcpv6Svr();
}

function disabledhcpd()
{
	document.dhcpd.dhcpdenable[0].checked = true;
	showDhcpv6Svr();
}

function enabledhcprelay()
{
	document.dhcpd.dhcpdenable[1].checked = true;
	showDhcpv6Svr();
}

function autodhcpd()
{
	document.dhcpd.dhcpdenable[3].checked = true;
	showDhcpv6Svr();
}

function isConfigurable(admin)
{
	if(admin)
	{
		with ( document.forms[0] ) 
		{
			document.getElementById('dhcpv6').className="gray_picture";
		}	
	}	
}

</SCRIPT>
</head>

<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000">
<blockquote>
<DIV align="left" id="dhcpv6" style="padding-left:20px; padding-top:5px">

<form action=/boaform/formDhcpv6Server method=POST name="dhcpd">
<div class="tip" style="width:90% ">
	<b>DHCPV6 configuration</b><br><br>	
</div>

<table border=0 width="500" cellspacing=4 cellpadding=0>
  <tr>
  <td>DHCPv6 Mode:   
  <input type="radio" name=dhcpdenable value=0 onClick="disabledhcpd()">Disable&nbsp;
<div id=advancedDHCPv6setting style="display:none"><input type="radio"name=dhcpdenable value=1 onClick="enabledhcprelay()">Relay&nbsp;
<input type="radio"name=dhcpdenable value=2 onClick="enabledhcpd()">Server(Manual)&nbsp;
</div><input type="radio"name=dhcpdenable value=3 onClick="autodhcpd()">Enable;


  </td>
  </tr>
</table>

<table border="0" width="500" cellpadding="0" cellspacing="0">
<hr size=2 noshade align=top>
  <tr><td ID="displayDhcpSvr"></td></tr>
</table>

   <br>
      <input type="hidden" value="/dhcpdv6_en.asp" name="submit-url">

<script>
	document.dhcpd.dhcpdenable[3].checked = true;
	
	showDhcpv6Svr();
</script>

 <input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
 </DIV>
<script>
	var userType=0;
	isConfigurable(userType);
	check_user_page_ctrl();
</script>
</blockquote>
</body>

</html>
