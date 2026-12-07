<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<HTML>
<HEAD>
<TITLE>Daily Application</TITLE>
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


/********************************************************************
**          on document load
********************************************************************/
function ForbiddenVoipBasicInput()
{
	
}

function on_init()
{

}
function isValidIPv4(ip) 
{
	return /^(?:25[0 - 5]|2[0 - 4][0 - 9]|[01]?[0 - 9][0 - 9]?)\.(?:25[0 - 5]|2[0 - 4][0 - 9]|[01]?[0 - 9][0 - 9]?)\.(?:25[0 - 5]|2[0 - 4][0 - 9]|[01]?[0 - 9][0 - 9]?)\.(?:25[0 - 5]|2[0 - 4][0 - 9]|[01]?[0 - 9][0 - 9]?)$/.test(ip);
}

function isValidDomain(url) 
{
	if(url.length === 0)
		return true;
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
function on_submit() 
{

	if((form.register_addr.value != "") && (!sji_checkvip(form.register_addr.value) && !sji_checkhostname(form.register_addr.value, 1, 32) && !isIpv6Address(form.register_addr.value)))
	{
		alert("Primary SIP Register Please Input legal hostname!");
		return false;
	}
	if(!isValidDomain(form.register_addr.value))
	{
		alert("Primary SIP Register Please Input legal hostname!");
		return false;
	}
	if((form.register_port.value != "") && !sji_checkdigitrange(form.register_port.value, 1, 65535))
	{
		alert("Primary SIP Register Please Input legal Port!");
		return false;
	}

	if((form.backupreg_addr.value != "") && ((!sji_checkvip(form.backupreg_addr.value)) && (!sji_checkhostname(form.backupreg_addr.value, 1, 32)) && !isIpv6Address(form.register_addr.value)))
	{
		alert("Secondery SIP Register Please Input legal hostname!");
		return false;
	}
	if(!isValidDomain(form.backupreg_addr.value))
	{
		alert("Secondery SIP Register Please Input legal hostname!");
		return false;
	}

	if((form.backupreg_port.value != "") && !sji_checkdigitrange(form.backupreg_port.value, 1, 65535))
	{
		alert("Secondery SIP Register Please Input legal Port!");
		return false;
	}

	if((form.proxy0_addr.value != "") && (!sji_checkvip(form.proxy0_addr.value) && !sji_checkhostname(form.proxy0_addr.value, 1, 32) && !isIpv6Address(form.proxy0_addr.value)))
	{
		alert("Primary SIP Proxy Please Input legal hostname!");
		return false;
	}
	if(!isValidDomain(form.proxy0_addr.value))
	{
		alert("Primary SIP Proxy Please Input legal hostname!");
		return false;
	}
	if((form.proxy0_port.value == "") || !sji_checkdigitrange(form.proxy0_port.value, 1, 65535))
	{
		alert("Primary SIP Proxy Please Input legal Port!");
		return false;
	}

	if((form.proxy1_addr.value != "") && (!sji_checkvip(form.proxy1_addr.value) && !sji_checkhostname(form.proxy1_addr.value, 1, 32) && !isIpv6Address(form.proxy1_addr.value)))
	{
		alert("Secondary SIP Proxy Please Input legal hostname!");
		return false;
	}
	if(!isValidDomain(form.proxy1_addr.value))
	{
		alert("Primary SIP Proxy Please Input legal hostname!");
		return false;
	}
	if(!(form.proxy1_port.value == "") && !sji_checkdigitrange(form.proxy1_port.value, 1, 65535))
	{
		alert("Secondary SIP Proxy Please Input legal Port!");
		return false;
	}

	if(!(form.port1_number.value == "") && !sji_checkphonenumber(form.port1_number.value, 1, 32))
	{
		alert("Line 1 Please Input legal No.!");
		return false;
	}
	if(!(form.port1_login_id.value == "") && !sji_checkphonenumber(form.port1_login_id.value, 1, 32))
	{
		alert("Line 1 Please Input legal Username!");
		return false;
	}
	if(!(form.port1_password.value == "") &&!sji_checkphonenumber(form.port1_password.value, 1, 32))
	{
		alert("Line 1 Please Input legal password!");
		return false;
	}
	if((form.max_voip_ports.value == 2)&&!(form.port2_number.value == "") && !sji_checkphonenumber(form.port2_number.value, 1, 32))
	{
		alert("Line 2 Please Input legal Number!");
		return false;
	}
	if((form.max_voip_ports.value == 2)&&!(form.port2_login_id.value == "") && !sji_checkusername(form.port2_login_id.value, 1, 32))
	{
		alert("Line 2 Please Input legal Username!");
		return false;
	}
	if((form.max_voip_ports.value == 2)&&!(form.port2_password.value == "") &&!sji_checkpswnor(form.port2_password.value, 1, 32))
	{
		alert("Line 2 Please Input legal Password!");
		return false;
	}
	if((form.proxy0_reg_expire.value == "") || !sji_checkdigitrange(form.proxy0_reg_expire.value, 10, 86400))
	{
		alert("Primary SIP Proxy Register Expire out of range [10-86400]!");
		return false;
	}
	if((form.proxy1_reg_expire.value == "") || !sji_checkdigitrange(form.proxy1_reg_expire.value, 10, 86400))
	{
		alert("Secondary SIP Proxy Register Expire out of range [10-86400]!");
		return false;
	}
	if((form.proxy1_enable.checked == true) && (form.port1_account_enable.checked != true)&&(form.port2_account_enable.checked != true))
	{
		alert("Enable line account before enable Secondary sip proxy");
		return false;
	}
	if((form.max_voip_ports.value == 2) && (form.port1_number.value!="")&&(form.port1_number.value == form.port2_number.value))
	{
		alert("Line 1 gets The Same No. With Line 2.");
		return false;
	}
	if(!isValidDomain(form.proxy0_obAddr.value) || !isValidDomain(form.proxy1_obAddr.value))
	{
		alert("Primary SIP Proxy Please Input legal hostname!");
		return false;
	}
	if(!isValidDomain(form.proxy0_domain_name.value) || !isValidDomain(form.proxy1_domain_name.value))
	{
		alert("Primary SIP Proxy Please Input legal hostname!");
		return false;
	}
	form.submit();
	//submit();
}
</SCRIPT>
</HEAD>

<!-------------------------------------------------------------------------------------->
<!--主页代码-->
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000">
	<blockquote>
		<DIV align="left" style="padding-left:20px; padding-top:5px">
			<form id="form" action=/boaform/admin/voip_e8c_set method=POST name="BasicVoipSet"><!--Bohannon-->
			<input type=hidden name=max_voip_ports value="1">
				<td>
				<!--Added by ganlin on 20170703 for BUG#0002905.-->
				<br>
				<table border="0" cellpadding="0" cellspacing="0" width="700">
					<tr>
						<td width="200px">Server Type</td><td><select name=servertype style="width:140px">"<option>IMS SIP</option><option selected>Soft Switch SIP</option><option></option>"</select></td>
					</tr>
				</table>
				<!-- Added by peichao for mission#0011734 -->
				
				<!-- End of mission#0011734 -->
				<!--Added by Yeheng.Deng on  2017-08-24  for  BUG#0002986 -->
				<br>
				<b>Primary SIP Register Addr</b>				
				<table border="0" cellpadding="0" cellspacing="0" width="700">
					<tr>
						<td width="200px">SIP Register Addr:</td><td><input name="register_addr" size="16" maxlength="32" type="text" style="width:140px" value=""> </td>
					</tr>
					<tr>
						<td>Port:</td><td><input name="register_port" size="16" maxlength="32" style="width:140px" value="5060"></td>
					</tr>
				</table>
				<br>
				
				<b>Secondery SIP Register Addr</b>					
				<table border="0" cellpadding="0" cellspacing="0" width="700">
					<tr>
						<td width="200px">SIP Register Addr:</td><td><input name="backupreg_addr" size="16" maxlength="32" type="text" style="width:140px" value=""> </td>
					</tr>
					<tr>
						<td>Port:</td><td><input name="backupreg_port" size="16" maxlength="32" style="width:140px" value="5060"></td>
					</tr>
				</table>
				<br>
				<!--End of BUG #0002986  -->
				
				<b>Primary SIP Proxy</br>
				<table border="0" cellpadding="0" cellspacing="0" width="700">
					<tr>
						<td width="200px">Address:</td><td><input name="proxy0_addr" size="16" maxlength="32" type="text" style="width:140px" value=""> </td>
					</tr>
					<tr>
						<td>Subscribe</td><td><input type="checkbox" name="proxy0_subscribe_enable" value="enable" ></td>
					</tr>				
					<tr>
						<td>PORT:</td><td><input name="proxy0_port" size="16" maxlength="32" style="width:140px" value="5060"></td>
					</tr>
					<tr>
						<td>Enable Outbound Proxy</td><td><input name="proxy0_obEnable" type="checkbox" value="enable" ></td>
					</tr>
					<tr>
						<td>Outbound Proxy Addr:</td><td><input name="proxy0_obAddr" size="16" maxlength="32" type="text" style="width:140px" value=""></td>
					</tr>
					<tr>
						<td>Outbound Proxy Port:</td><td><input name="proxy0_obPort" size="16" maxlength="32" style="width:140px" value="5060"></td>
					</tr>
					<tr>
						<td>SIP Domain:</td><td><input name="proxy0_domain_name" size="16" maxlength="32" type="text" style="width:140px" value=""> </td>
					</tr>
					<tr>
						<td>Reg Expire (sec):</td><td><input name="proxy0_reg_expire" size="16" maxlength="32" style="width:140px" value="3600"></td>
					</tr>
					<tr>
						<td>Enable Session timer</td><td><input name="proxy0_sessionEnable" type="checkbox" value="enable" checked></td>
					</tr>
					<tr>
						<td>Session Expire (sec):</td><td><input name="proxy0_sessionExpiry" size="16" maxlength="32" style="width:140px" value="1800"></td>
					</tr>
				</table>
				<br>

				<b>Secondary SIP Proxy</b>
				<table border="0" cellpadding="0" cellspacing="0" width="700">
					<tr>
						<td width="200px">Enable Secondary SIP</td><td><input name="proxy1_enable" type="checkbox"  value="enable" ></td>
					</tr>				
					<tr>
						<td>Subscribe</td><td><input type="checkbox" name="proxy1_subscribe_enable" value="enable" ></td>
					</tr>
					<tr>
					<tr>
						<td width="200px">Address:</td><td><input name="proxy1_addr" size="16" maxlength="32" type="text" style="width:140px" value=""> </td>
					</tr>
					<tr>
						<td>PORT:</td><td><input name="proxy1_port" size="16" maxlength="32" style="width:140px" value="5060"></td>
					</tr>
					<tr>
						<td>Enable Outbound Proxy</td><td><input name="proxy1_obEnable" type="checkbox" value="enable" ></td>
					</tr>
					<tr>
						<td>Outbound Proxy Addr:</td><td><input name="proxy1_obAddr" size="16" maxlength="32" type="text" style="width:140px" value=""></td>
					</tr>
					<tr>
						<td>Outbound Proxy Port:</td><td><input name="proxy1_obPort" size="16" maxlength="32" style="width:140px" value="5060"></td>
					</tr>
					<tr>
						<td>SIP Domain:</td><td><input name="proxy1_domain_name" size="16" maxlength="32" type="text" style="width:140px" value=""> </td>
					</tr>
					<tr>
						<td>Reg Expire (sec):</td><td><input name="proxy1_reg_expire" size="16" maxlength="32" style="width:140px" value="3600"></td>
					</tr>
					<tr>
						<td>Enable Session timer</td><td><input name="proxy1_sessionEnable" type="checkbox" value="enable" checked></td>
					</tr>
					<tr>
						<td>Session Expire (sec):</td><td><input name="proxy1_sessionExpiry" size="16" maxlength="32" style="width:140px" value="1800"></td>
					</tr>
				</table>
				<br>
				
				<b>Line1</b>
<table border=0 cellpadding=0 cellspacing=0 width=700>
<tr>
<td width=200px>Enabled</td><td><input name=port1_account_enable type=checkbox value=enable  ></td>
</tr>
<tr>
<td>Account number:</td><td><input name=port1_number size=16 maxlength=32 style=width:140px value=></td>
</tr>
<tr>
<td>Account name:</td><td><input name=port1_login_id size=16 maxlength=32 style=width:140px value=></td>
</tr>
<tr>
<td>Account password:</td><td><input name=port1_password size=16 maxlength=32 type=password style=width:140px value=></td>
</tr>
</table>

				

				<input type="button" class="button" name="btnDown" value="Save/Apply" onClick="on_submit()">
				<input type="hidden" name="submit-url" value="">
				<input type="hidden" name="web_language" value="1">
			<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
		</DIV>
	<script>
		ForbiddenVoipBasicInput();
	</script>
	</blockquote>
</body>

</html>
