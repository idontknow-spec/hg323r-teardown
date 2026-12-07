<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<HTML>
<HEAD>
<TITLE>HG323R-DHCP</TITLE>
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

var popUpWin=0;

var cgi = new Object();


var old_lan_ip = null;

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
	}
}

/********************************************************************
**          on document load
********************************************************************/
<!-- Added by dyh for bug#0003874 -->
function dns4ModeChange()
{
	with ( document.dhcpd )
	{
		var dns_mode =ipv4landnsmode.value;
		
		Ipv4Dns1.disabled = true;
		Ipv4Dns2.disabled = true;
		switch(dns_mode){
			case '0': //HGWProxy
					break;
			case '1': //Static
					Ipv4Dns1.disabled = false;
					Ipv4Dns2.disabled = false;
					break;
			case '2': //FromISP
					break;
					
		}
	}

}

function on_init()
{
	sji_docinit(document, cgi);
	typeClick();
    //dnsClick(); // Added by Jack.Tam on 2017-04-27. For BUG#0002808.
	old_lan_ip = document.forms[0].uIp.value;
	check_user_page_ctrl();
}

/********************************************************************
**          on document update
********************************************************************/
function typeClick(obj)
{
	with ( document.forms[0])
	{
		if(uDhcpType[0].checked  == true)
		{
			dhcpRangeStart.disabled = true;
			dhcpRangeEnd.disabled = true;
			//ipMask.disabled = true;//LGD_FOR_TR098
			ulTime.disabled = true;
			uServerIp.disabled = true;
			Ipv4Dns1.disabled = true;
			Ipv4Dns2.disabled = true;
			ipv4landnsmode.disabled = true;
		}
		else if(uDhcpType[1].checked  == true)
		{
			dhcpRangeStart.disabled = false;
			dhcpRangeEnd.disabled = false;
			//ipMask.disabled = false;//LGD_FOR_TR098
			ulTime.disabled = false;
			uServerIp.disabled = true;
			ipv4landnsmode.disabled = false;
			dns4ModeChange();
		}
		else
		{
			dhcpRangeStart.disabled = true;
			dhcpRangeEnd.disabled = true;
			//ipMask.disabled = true;//LGD_FOR_TR098
			ulTime.disabled = true;
			uServerIp.disabled = false;
			Ipv4Dns1.disabled = true;
			Ipv4Dns2.disabled = true;
			ipv4landnsmode.disabled = true;
		}
	}
}

/* Added by Jack.Tam on 2017-04-27. For BUG#0002808. */
function dnsClick(obj)
{
	with ( document.forms[0])
	{
		if(dnsType[0].checked  == true)
		{
			dns1.disabled = true;
			dns2.disabled = true;
		}
		else if(dnsType[1].checked  == true)
		{
			dns1.disabled = false;
			dns2.disabled = false;
		}
		else
		{
			dns1.disabled = true;
			dns2.disabled = true;
		}
	}
}
/* End of BUG#0002808 */

function popUpWindow(URLStr, left, top, width, height)
{
	if(popUpWin)
	{
		if(!popUpWin.closed) popUpWin.close();
	}
	popUpWin = open(URLStr, "popUpWin", "toolbar=yes,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes,copyhistory=yes,width="+width+",height="+height+",left="+left+", top="+top+",screenX="+left+",screenY="+top+"");
}

function dhcpDevice()
{
	var loc = "net_dhcpdevice_en.asp";
	var code = "location=\"" + loc + "\"";
	eval(code);
}

function isSameSubNet(lan1Ip, lan1Mask, lan2Ip, lan2Mask)
{
	var count = 0;

	lan1a = lan1Ip.split(".");
	lan1m = lan1Mask.split(".");
	lan2a = lan2Ip.split(".");
	lan2m = lan2Mask.split(".");

	for (i = 0; i < 4; i++)
	{
		l1a_n = parseInt(lan1a[i]);
		l1m_n = parseInt(lan1m[i]);
		l2a_n = parseInt(lan2a[i]);
		l2m_n = parseInt(lan2m[i]);
		if ((l1a_n & l1m_n) == (l2a_n & l2m_n))
			count++;
	}
	if (count == 4)
		return true;
	else
		return false;
}

/********************************************************************
**          on document submit
********************************************************************/

function on_submit(reboot)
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
			if ( sji_checkvip(uIp.value) == false )
			{
				uIp.focus();
				alert("IP Address \"" + uIp.value + "\"Invalid IP Address");
				return;
			}
			if ( sji_checkmask(uMask.value) == false )
			{
				uMask.focus();
				alert("Subnet Mask\"" + uMask.value + "\"Invalid Subnet Mask");
				return;
			}
			if ( uDhcpType[1].checked == true )
			{
				/*
				//LGD_FOR_TR098
				if ( sji_checkmask(ipMask.value) == false )
				{
					ipMask.focus();
					alert("DHCP 子网掩码 \"" + ipMask.value + "\" 是无效的子网掩码.");
					return;
				}
				*/

				if (sji_checkvip(dhcpRangeStart.value) == false || !(isSameSubNet(uIp.value, uMask.value, dhcpRangeStart.value, uMask.value)))
				{
					dhcpRangeStart.focus();
					alert("Start IP Address\"" + dhcpRangeStart.value + "\"Invalid IP Address");
					return;
				}
				if ( sji_checkvip(dhcpRangeEnd.value) == false || !(isSameSubNet(uIp.value, uMask.value, dhcpRangeEnd.value, uMask.value)))
				{
					dhcpRangeEnd.focus();
					alert("End IP Address\"" + dhcpRangeEnd.value + "\"Invalid IP Address");
					return;
				}
				if (sji_ipcmp(dhcpRangeStart.value, dhcpRangeEnd.value) > 0)
				{
					alert("End IP Address Must Equal or Greater than Start IP Address");
					return;
				}
			}
			else if ( uDhcpType[2].checked == true )
			{
				if ( sji_checkvip(uServerIp.value) == false )
				{
					uServerIp.focus();
					alert("DHCP Server Ip Address\"" + uServerIp.value + "\"Invalid IP Address");
					return;
				}
			}
			if(old_lan_ip != uIp.value)
				alert("you have Changed IP to \"" + uIp.value + "\"，Note to change DHCP server address pool to make sure PC can access to device");

			<!-- Added by dyh for bug#0003874 -->
			if(ipv4landnsmode.value == 1)
			{
				if ( sji_checkvip(Ipv4Dns1.value) == false )
				{
					Ipv4Dns1.focus();
					alert(Ipv4Dns1.value + "is invalid DNS Address");
					return;
				}
				if ( sji_checkvip(Ipv4Dns2.value) == false )
				{
					Ipv4Dns2.focus();
					alert(Ipv4Dns2.value + "is invalid DNS Address");
					return;
				}
			}
			
			submit();
		}
	}
}
function isConfigurable(admin)
{
	if(admin)
	{
		with ( document.forms[0] ) 
		{
			document.getElementById('hgu_dhcp').className="gray_picture";
		}	
	}	
}
</script>
</head>
<!-------------------------------------------------------------------------------------->
<!--主页代码-->
	<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" onLoad="on_init();">
		<blockquote>
			<DIV align="left" id="hgu_dhcp" style="padding-left:20px; padding-top:10px">
				<form action=/boaform/formDhcpServer method=POST name="dhcpd">
					<b>LAN Settings</b><br>
					<br>
					Configure the IP address and subnet mask of the LAN access ports of the CPE. Click "Save/Apply" button to save the LAN configuration.<!--&nbsp; "重启"按钮保存局域网配置数据和重启路由器以使新的配置持久生效。--><br>
					<div id="rstip" style="display:none;"><font color="red">Note:Settings On this page Will Take Effect On REBOOT!</font><br></div>
					<hr align="left" class="sep" size="1" width="90%">
					<table border="0" cellpadding="0" cellspacing="0">
						<tr>
						<td width="150">IP Address:</td>
						<td><input type="text" name="uIp" value=192.168.1.1></td>
						</tr>
						<tr>
						<td>Subnet Mask:</td>
						<td><input type="text" name="uMask" value=255.255.255.0></td>
						</tr>
					</table>
					<br>
					<div id="dhcpInfo">
					<table border="0" cellpadding="0" cellspacing="0">
						<tr>
						<td colspan="2"><input type="radio" name="uDhcpType" value = "0" onClick="typeClick(this);">&nbsp;&nbsp;Disable DHCP Server</td>
						</tr>
						<tr>
						<td colspan="2"><input type="radio" name="uDhcpType" value = "1" onClick="typeClick(this);">&nbsp;&nbsp;Enable DHCP Server</td>
						</tr>
						<tr>
						<td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Start IP Address</td>
						<td><input type="text" name="dhcpRangeStart" value=192.168.1.2></td>
						</tr>
						<tr>
						<td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;End IP Address</td>
						<td><input type="text" name="dhcpRangeEnd" value=192.168.1.254></td>
						</tr>
<!--
						<tr>
						<td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;子网掩码:</td>
						<td><input type="text" name="ipMask"></td>
						<td><input type="hidden" name="ipMask"></td>
						</tr>
-->
						<tr>
						<td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Lease Time</td>
						<td><select size="1" name="ulTime">
						<option value="60">One Minute</option>
						<option value="3600">One Hour</option>
						<option  value="86400" >One Day</option>
						<option value="604800">One Week</option>
						</select>
						</td>
						</tr>
						<!-- Added by dyh for bug#0003874 -->
						<tr>
						<td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Lan Dns Mode</td>
						<td><select  size="1" name="ipv4landnsmode"  onChange="dns4ModeChange()">
											<option value="0">HGWProxy</option>
											<option value="1">Static</option>
											<option value="2">FromISP</option>
									</select>
									</td>
						</tr> 
						<tr>
							<td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Primary Dns</td>								
							<td><input type="text" name="Ipv4Dns1" value=192.0.2.162 ></td>
						</tr>
						<tr>
							<td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Secondary Dns</td>	
							<td><input type="text" name="Ipv4Dns2"  value=1.1.1.1 ></td>
						</tr>
						<!-- End of bug#0003874 -->	
					</table>
					</div>
					<div id="relayInfo">
					<table border="0" cellpadding="0" cellspacing="0">
						<tr>
						<td colspan="2"><input type="radio" name="uDhcpType" value = "2" onClick="typeClick(this)">&nbsp;&nbsp;Enable DHCP Proxy</td>
						</tr>
						<tr>
						<td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;DHCP Server IP Address&nbsp;&nbsp;</td>
						<td><input type="text" name="uServerIp" value=172.19.31.4></td>
						</tr>
					</table>
					</div>
					<br>
<!--
					<b>&nbsp;&nbsp;预留IP地址</b><br>
					<br>
					&nbsp;&nbsp;选择"编辑预留IP地址列表" 来配置预留IP地址列表。<br>
					&nbsp;&nbsp;注意1:最多预留10个ip地址和特殊的mac。 <br>
					&nbsp;&nbsp;注意2:当新增加了一个预留IP，必须重启设备使配置生效。<br>
					<br>
-->
					<table border="0" width="520">
						<tr>
						<td>
						<INPUT type="button" class="button" onClick="popUpWindow('net_mopreipaddr_en.asp',350,350,500,300);" value="Edit Reserved IP Address">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<!-- Bohannon for dhcp
						<INPUT type="button" class="button" onClick="dhcpDevice()" value="Edite DHCP IP Pool">
						-->
						</td>
						</tr>
					</table>
					<br>

					<hr align="left" class="sep" size="1" width="90%">
					<br>
					<input type="button" class="button" onClick="on_submit(0);" value="Save/Apply">&nbsp; &nbsp; &nbsp; &nbsp;
					<!--<input type="button" class="button" onClick="on_submit(1);" value="重启">-->
					<input type="hidden" name="submit-url" value="">
				<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
			</div>
		</blockquote>
	</body>

<script>
		pool_ipprefix='';
	en_dnsopt=1;
	dnsopt=2;
	document.dhcpd.uDhcpType[1].checked = true;


	var lease_time = 86400;

	if(lease_time == 60)
		document.dhcpd.ulTime.selectedIndex = 0;
	else if(lease_time == 3600)
		document.dhcpd.ulTime.selectedIndex = 1;
	else if(lease_time == 86400)
		document.dhcpd.ulTime.selectedIndex = 2;
	else if(lease_time == 604800)
		document.dhcpd.ulTime.selectedIndex = 3;
	else
		document.dhcpd.ulTime.selectedIndex = -1;
		
	document.dhcpd.ipv4landnsmode.value=2;
	dns4ModeChange();
</script>
<script>
	var userType=0;
	isConfigurable(userType);
	check_user_page_ctrl();
</script>
</html>
