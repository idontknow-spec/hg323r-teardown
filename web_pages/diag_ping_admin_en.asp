<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<HTML>
<HEAD>
<TITLE>PING TEST</TITLE>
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
var links = new Array();
with(links){push(new it_nr("1_TR069_INTERNET_R_VID_140", new it("vpi", 0), new it("qos", 0), new it("vci", 0), new it("pcr", 0), new it("scr", 0), new it("mbs", 0), new it("encap", 1), new it("napt", 1), new it("cmode", 2), new it("brmode", 0), new it("AddrMode", 0), new it("pppUsername", "user1234_sid@ftth.isp.example"), new it("pppAuth", 0), new it("pppServiceName", "BSNL"), new it("pppACName", ""), new it("pppCtype", 0), new it("ipDhcp", 0), new it("ipAddr", "0.0.0.0"), new it("remoteIpAddr", "0.0.0.0"), new it("netMask", "0.0.0.0"), new it("vlan", 1), new it("vid", 140), new it("vprio", 1), new it("vpass", 0), new it("itfGroup", 17), new it("PPPoEProxyEnable", 0), new it("PPPoEProxyMaxUser", 0), new it("applicationtype", 0), new it("ifIndex", 65536)));
}

/********************************************************************
**          on document load
********************************************************************/
function on_Apply(){
	if( !sji_checkvip(document.forms[0].target_addr.value) && !sji_checkhostname(document.forms[0].target_addr.value)
		&& !isIPv6(document.forms[0].target_addr.value)){
		alert("Dest Address Error!");
		document.forms[0].target_addr.focus();
		return false;
	}

	return true;
}
</SCRIPT>
</HEAD>

<!-------------------------------------------------------------------------------------->
<!--主页代码-->
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000">
	<blockquote>
	<form id="form" action=/boaform/admin/formPing method=POST>
		<div align="left" style="padding-left:20px;"><br>
			<div align="left"><b>PING Test</b></div>
			<br>
			<table width="50%" align="left" valign="middle">
			<tr><td>Dest IP Address: <input type="text" name="target_addr" maxlength="60" /></td></tr>
			<tr><td>WAN Interface: <select name="waninf"><option value="1_TR069_INTERNET_R_VID_140">1_TR069_INTERNET_R_VID_140</option>
</select></td></tr>
			<tr><td><br><input type="submit" value="Ping" width="100px" onClick="return on_Apply();" /></td></tr>
			</table>
		</div>
	<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
	</blockquote>
</body>
</html>
