<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--System default template-->
<HTML>
<HEAD>
<TITLE>HG323R-DHCP</TITLE>
<META http-equiv=pragma content=no-cache>
<META http-equiv=cache-control content="no-cache, must-revalidate">
<META http-equiv=content-type content="text/html; charset=gbk">
<META http-equiv=content-script-type content=text/javascript>
<!--System common css-->
<STYLE type=text/css>
@import url(/style/default.css);
</STYLE>
<!--System common script-->
<SCRIPT language="javascript" src="common.js"></SCRIPT>
<SCRIPT language="javascript" src="share.js"></SCRIPT>
<SCRIPT language="javascript" type="text/javascript">

var popUpWin=0;

var UserInfo = 1;
var PageCtrlLimit = 0;

function check_user_page_ctrl()
{
	if(UserInfo==0 && PageCtrlLimit==1)
	{
		for(var i=0; i<document.forms[0].length;i++)
		{
			document.forms[0].elements[i].disabled = true;
		}
		for(var i=0; i<document.forms[1].length;i++)
		{
			document.forms[1].elements[i].disabled = true;
		}
		for(var i=0; i<document.forms[2].length;i++)
		{
			document.forms[2].elements[i].disabled = true;
		}
	}
}

//var cgi = new Object();

/********************************************************************
**          on document load
********************************************************************/

function on_init()
{
//	sji_docinit(document, cgi);
}

/********************************************************************
**          on document update
********************************************************************/

function popUpWindow(URLStr, left, top, width, height)
{
	if(popUpWin)
	{
		if(!popUpWin.closed) popUpWin.close();
	}
	popUpWin = open(URLStr, "popUpWin", "toolbar=yes,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes,copyhistory=yes,width="+width+",height="+height+",left="+left+", top="+top+",screenX="+left+",screenY="+top+"");
}


/********************************************************************
**          on document submit
********************************************************************/

function on_lanipv6addrform_submit(reboot)
{
	if(reboot)
	{
		var loc = "mgm_dev_reboot.asp";
		var code = "location.assign(\"" + loc + "\")";
		eval(code);
	}
	else
	{
		with ( document.forms[0] )
		{
			if ( document.lanipv6addrform.lanIpv6addr.value == "" )
			{
				document.lanipv6addrform.lanIpv6addr.focus();
				alert("IP Address \"" + document.lanipv6addrform.lanIpv6addr.value + "\"Invilad IP Address");
				return false;
			}
			else
			{
				if ( isLinkLocalIpv6Address(document.lanipv6addrform.lanIpv6addr.value) == 0) {
					alert("Invalid LAN IPv6 address!");	
					document.lanipv6addrform.lanIpv6addr.focus();
					document.lanipv6addrform.lanIpv6addr.value ="fe80::1";
					return false;
				}

			}
			submit();
		}
	}
}




function prefixModeChange()
{
	with ( document.lanipv6prefixmodeform )
	{
		var prefix_mode =ipv6lanprefixmode.value;
		
		v6delegated_WANConnection.style.display = 'none';
		staticipv6prefix.style.display = 'none';
		switch(prefix_mode){
			case '0': //WANDelegated
					v6delegated_WANConnection.style.display = 'block';
					break;
			case '1': //Static
					staticipv6prefix.style.display = 'block';
					break;
					
		}
	}
}

function dnsModeChange()
{
	with ( document.lanipv6dnsform )
	{
		var dns_mode =ipv6landnsmode.value;
		
		v6dns_WANConnection.style.display = 'none';	
		v6dns_Staic.style.display = 'none';
		switch(dns_mode){
			case '0': //HGWProxy
					break;
			case '1': //WANConnection
					v6dns_WANConnection.style.display = 'block';
					break;
			case '2': //Static
					v6dns_Staic.style.display = 'block';
					if(Ipv6Dns1.value == "::") //clear the value
						Ipv6Dns1.value ="";
					if(Ipv6Dns2.value == "::")
						Ipv6Dns2.value ="";

					break;
					
		}
	}

}

//Handle DNSv6 mode
function on_lanipv6dnsform_submit(reboot)
{

	with ( document.lanipv6dnsform )
	{
	
		if ( ipv6landnsmode.value==2 ){  //static
				if(Ipv6Dns1.value == "" && Ipv6Dns2.value == "" )  //Both DNS setting is NULL
				{
					Ipv6Dns1.focus();
					alert("IPv6　DNS Address" + Ipv6Dns1.value + "\"is Illegal IPv6 Prefix Address.");
					return false;
				}
				else if (Ipv6Dns1.value != "" || Ipv6Dns2.value != ""){
					if(Ipv6Dns1.value != "" ){
						if (! isUnicastIpv6Address( Ipv6Dns1.value) ){
								alert("Primary IPv6 DNS Address\"" + Ipv6Dns1.value + "\"is Illegal！");
								Ipv6Dns1.focus();
								return false;
						}
					}
					if(Ipv6Dns2.value != "" ){
						if (! isUnicastIpv6Address( Ipv6Dns2.value) ){
								alert("Primary IPv6 DNS Address\"" + Ipv6Dns2.value + "\"is Illegal！");
								Ipv6Dns2.focus();
								return false;
						}
					}
				}
		}	
		submit();
	}	
}

//Handle Prefix v6 mode
function on_lanipv6prefixmodeform_submit(reboot)
{
	with ( document.lanipv6prefixmodeform )
	{
			if ( ipv6lanprefixmode.value==1 ){
				if(document.lanipv6prefixmodeform.lanIpv6prefix.value == "" )
				{
					document.lanipv6prefixmodeform.lanIpv6prefix.focus();
					alert("IP Address\"" + document.lanipv6prefixmodeform.lanIpv6prefix.value + "\" is Illegal IPv6 Prefix.");
					return false;
				}
				else if ( validateKeyV6Prefix(document.lanipv6prefixmodeform.lanIpv6prefix.value) == 0) { //check if is valid ipv6 address
					alert("IllegalLAN IPv6 Prefix Length!");	
					document.lanipv6prefixmodeform.lanIpv6prefix.focus();
					return false;
				}
			}
			submit();
	}
}

/*
function on_lanipv6prefixform_submit(reboot)
{
	if(reboot)
	{
		var loc = "mgm_dev_reboot.asp";
		var code = "location.assign(\"" + loc + "\")";
		eval(code);
	}
	else
	{
		with ( document.lanipv6prefixform )
		{
			if ( document.lanipv6prefixform.lanIpv6prefix.value == "" )
			{
				document.lanipv6addrform.lanIpv6prefix.focus();
				alert("IP Address \"" + document.lanipv6prefixform.lanIpv6prefix.value + "\" Invilad IPv6 Prefix Address.");
				return false;
			}
		
			else
			{
				if ( validateKeyV6Prefix(document.lanipv6prefixform.lanIpv6prefix.value) == 0) {
					alert("Invalid LAN IPv6 Prefix Length!");	
					document.formlanipv6prefix.lanIpv6prefix.focus();
					document.formlanipv6prefix.lanIpv6prefix.value ="";
					return false;
				}
			}
					
			submit();
		}
	}
}
*/
function isConfigurable(admin)
{
	if(admin)
	{
		with ( document.forms[0] ) 
		{
			document.getElementById('lanipv6').className="gray_picture";
			document.getElementById('lanipv6dns').className="gray_picture";
			document.getElementById('lanipv6prefix').className="gray_picture";
		}	
	}	
}
</script>
</head>
<!-------------------------------------------------------------------------------------->
<!--Home Code-->
	<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" onLoad="on_init();">
		<blockquote>
			<DIV align="left" id="lanipv6" style="padding-left:20px; padding-top:10px">
				<form action=/boaform/formlanipv6 method=POST name="lanipv6addrform">
					<b>LAN IPv6 Address&nbsp;Settings</b><br>
					<br>
					Configure the IPv6 address and subnet mask of the LAN access ports of the CPE. Click "Save/Apply" button to save the LAN configuration.<!--&nbsp; "reboot"button will save config , and reboot will affect new rule always. --><br>
					<div id="rstip" style="display:none;"><font color="red">Note:Settings On this page Will Take Effect On REBOOT!</font><br></div>
					<hr align="left" class="sep" size="1" width="90%">
					<table border="0" cellpadding="0" cellspacing="0">
						<tr>
						<td width="150">IPv6 Address:</td>
						<td><input type="text" name="lanIpv6addr" value=fe80::1></td>
						</tr>
					</table>

					<hr align="left" class="sep" size="1" width="90%">
					<br>
					<input type="button" class="button" onClick="on_lanipv6addrform_submit(0);" value="Save/Apply">&nbsp; &nbsp; &nbsp; &nbsp;
					<!--Added by ganlin on 20171025 for bug#0003069.-->
				    <!--<input type="hidden" value="/ipv6.asp" name="submit-url"> -->
				    <input type="hidden" value="/ipv6_en.asp" name="submit-url">
				    <!--Added end.-->
				<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
			</div>
			
			<DIV align="left" id="lanipv6dns" style="padding-left:20px; padding-top:10px">
				<form action=/boaform/formlanipv6dns method=POST name="lanipv6dnsform">
					<b>LAN DNS Server&nbsp;Config</b><br>
					<br>
					LAN IPv6 DNS Server.&nbsp;<br><!--&nbsp; The restart button saves the LAN configuration data and restarts the router for the new configuration to last.--><br>
					<div id="rstip" style="display:none;"><br></div>
					<hr align="left" class="sep" size="1" width="90%">
					<table border="0" cellpadding="0" cellspacing="0">
						<tr>
						<td width="150">LAN DNS</td>
						<td><select name="ipv6landnsmode"  onChange="dnsModeChange()">
  							<option value="0">HGWProxy</option>
							<option value="1">WANConnection</option>
  							<option value="2">Static</option>
							</select></td> 
						</tr>
						<tr><td><div id='v6dns_WANConnection' style="display:none;"> Interface: <select name="ext_if" >  </select></div> </td><tr>
						
						
					</table>
					
					<div id='v6dns_Staic' style="display:none;"> 
					<table border="0" cellpadding="0" cellspacing="0">
						<tr nowrap>		
					<tr>
						<td width="150px">Primary IPv6 DNS:</td>
						<td><input type="text" name="Ipv6Dns1" size="36" maxlength="39" value=:: style="width:150px"></td>
					</tr>
					<tr>
						<td width="150px">Secondary IPv6 DNS:</td>
						<td><input type=text name="Ipv6Dns2" size="36" maxlength="39" value=:: style="width:150px"></td>
					</tr>
					</table>
						</div>

					<hr align="left" class="sep" size="1" width="90%">
					<br>
					<input type="button" class="button" onClick="on_lanipv6dnsform_submit(0);" value="Save/Apply">&nbsp; &nbsp; &nbsp; &nbsp;
					<!--Added by ganlin on 20171025 for bug#0003069.-->
					<!--<input type="hidden" value="/ipv6.asp" name="submit-url"> -->
					<input type="hidden" value="/ipv6_en.asp" name="submit-url">
					<!-- Added end.-->
				<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
			</div>
			
			
			<DIV align="left" id="lanipv6prefix" style="padding-left:20px; padding-top:10px">
				<form action=/boaform/formlanipv6prefix method=POST name="lanipv6prefixmodeform">
					<b>LAN IPv6 Prefix&nbsp;Settings</b><br>
					<br>
					Configure the IPv6 Prefix for LAN Device. &nbsp;Click "Save" to Enable LAN IPv6 Prefix Settings<br><b>If DHCP Prefix Proxy Enabled,Then Prefix Proxy Will be LAN Ipv6 Prefix!</b><!--&nbsp; "重启"按钮保存局域网配置数据和重启路由器以使新的配置持久生效。--><br>
					<div id="rstip" style="display:none;"><font color="red">Note:Settings On this page Will Take Effect On REBOOT!</font><br></div>
					<hr align="left" class="sep" size="1" width="90%">
					<table border="0" cellpadding="0" cellspacing="0">
						<tr>
						<td width="150">LAN</td>
						<td><select name="ipv6lanprefixmode"  onChange="prefixModeChange()">
  							<option value="0">WANDelegated </option>
							<option value="1">Static</option>
							<option value="3">Auto</option>
							</select></td> 
						</tr>
						<tr><td><div id='v6delegated_WANConnection' style="display:none;">Interface: <select name="ext_if" >  </select></div> </td><tr>
						
						
					</table>
					
					<div id="staticipv6prefix" style="display:none;">
					<table border="0" cellpadding="0" cellspacing="0">
						<tr>
						<td width="150">IPv6 Prefix: (ex.: 2001::/64)</td>
						<td><input type="text" name="lanIpv6prefix" value=></td>
						</tr>
					</table>
					</div>

					<hr align="left" class="sep" size="1" width="90%">
					<br>
					<input type="button" class="button" onClick="on_lanipv6prefixmodeform_submit(0);" value="Save/Apply">&nbsp; &nbsp; &nbsp; &nbsp;
					<input type="hidden" value="/ipv6_en.asp" name="submit-url">
				<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
			</div>
		</blockquote>
		
		
<script>

	ifIdx = 0;
	if (ifIdx != 65535)
		document.lanipv6prefixmodeform.ext_if.value = ifIdx;
	else
		document.lanipv6prefixmodeform.ext_if.selectedIndex = 0;

	document.lanipv6prefixmodeform.ipv6lanprefixmode.value = 0;
	
		ifIdx = 65536;
	if (ifIdx != 65535)
		document.lanipv6dnsform.ext_if.value = ifIdx;
	else
		document.lanipv6dnsform.ext_if.selectedIndex = 0;
	
	document.lanipv6dnsform.ipv6landnsmode.value=1;
	
	prefixModeChange();
	dnsModeChange();
	var userType=0;
	isConfigurable(userType);
	check_user_page_ctrl();
</script>
	</body>
</html>
