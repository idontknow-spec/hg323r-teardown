<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<html>
<head>
<title>LOGLEVEL SETTINGS</title>
<meta http-equiv=pragma content=no-cache>
<meta http-equiv=cache-control content="no-cache, must-revalidate">
<meta http-equiv=content-type content="text/html; charset=gbk">
<meta http-equiv=content-script-type content=text/javascript>
<!--系统公共css-->
<style type=text/css>
@import url(/style/default.css);
</style>
<!--系统公共脚本-->
<script language="javascript" src="common.js"></script>
<script type="text/javascript" src="share.js"></script>
<script language="javascript" type="text/javascript">
var addr = '0.0.0.0';
var port = 0;

function getLogPort()
{
	if (isNaN(port) || port == 0)
		port = 514; // default system log server port is 514

	return port;
}

/********************************************************************
**          on document update
********************************************************************/
function on_updatectrl() 
{
	with (document.forms[0]) {
		if (syslogEnable[0].checked) {
			recordLevel.disabled = true;
			dispLevel.disabled = true;
			sysMode.disabled = true;
			logAddr.disabled = true;
			logPort.disabled = true;
			logAddr.value = '';
			logPort.value = '';
		} else {
			recordLevel.disabled = false;
			dispLevel.disabled = false;
			sysMode.disabled = false;
			logAddr.disabled = false;
			logPort.disabled = false;
			logAddr.value = addr;
			logPort.value = getLogPort();
		}
		srvInfo.style.display = (sysMode.value & 2) ? "block" : "none";
	}
}

/********************************************************************
**          on document submit
********************************************************************/
function on_submit()
{
	with (document.forms[0]) {
		if (syslogEnable[1].checked == true && sysMode.value & 2) {
			if (sji_checkvip(logAddr.value) == false) {
				logAddr.focus();
				alert("Server IP\"" + logAddr.value +
				      "\"is Invalid, Try Again!");
				return;
			}
			if (sji_checkdigitrange(logPort.value, 1, 65535) ==
			    false) {
				logPort.focus();
				alert("Server Port\"" + logPort.value +
				      "\"is Invalid, Try Again!");
				return;
			}
		}
		submit();
	}
}
</script>
</head>

<!-------------------------------------------------------------------------------------->
<!--主页代码-->
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000">
	<blockquote>
		<div align="left" style="padding-left:20px; padding-top:5px">
			<form id="form" action="/boaform/admin/formSysLogConfig" method="post">
				<b>Syslog -- Configuration<br></b>
				<br>
				If Enabled Syslog Mode,System start to Log events whos loglevel is equal or higher than your settings.<br>
				<br>
				If Select Mode "Remote" or "Both，log events will be sent to both remote syslog server IP and Port.<br>
				<br>
				If Select Mode "Local" or "Both"，log events will be logged to local.<br>
				<br>
				Select,then Click "Save/Apply" to configuration<br>
				<br>
				<b><font color="red">Note: long enabled log function may cause configuration save to fail.</font></b><br>
				<br>
				<hr align="left" class="sep" size="1" width="90%">
				<table border="0" cellpadding="0" cellspacing="0">
				   <tr>
					  <td width="80">Log:</td>
					  <td><input name="syslogEnable" type="radio" value="0" onClick="on_updatectrl();" checked>Disable</td>
					  <td><input name="syslogEnable" type="radio" value="1" onClick="on_updatectrl();">Enable</td>
				   </tr>
				</table>
				<br>
				<table border="0" cellpadding="0" cellspacing="0">
				   <tr>
					  <td>LogLevel:</td>
					  <td colspan="2">
				  		<select name="recordLevel" size="1" style="width:120px ">
						<option selected value="0">Emergency</option><option value="1">Alert</option><option value="2">Critical</option><option value="3">Error</option><option value="4">Warning</option><option value="5">Notice</option><option value="6">Infomational</option><option value="7">Debugging</option>
						</select>
					 </td>
				   </tr>
				   <tr>
					  <td>DisplayLevel:</td>
					  <td colspan="2">
					  	<select name="dispLevel" size="1" style="width:120px ">
						<option selected value="0">Emergency</option><option value="1">Alert</option><option value="2">Critical</option><option value="3">Error</option><option value="4">Warning</option><option value="5">Notice</option><option value="6">Infomational</option><option value="7">Debugging</option>
						</select>
					  </td>
				   </tr>
				   <tr>
					  <td width="120">Mode:</td>
					  <td colspan="2">
				  		<select name="sysMode" size="1" onChange="if (this.selectedIndex == 0) { srvInfo.style.display = 'none'; } else { srvInfo.style.display = 'block'; }" style="width:120px ">
						<option value="1">Local</option><option value="2">Remote</option><option value="3">Both</option>
						</select>
					 </td>
				   </tr>
				</table>
				<div id="srvInfo">
				   <table border="0" cellpadding="0" cellspacing="0">
					  <tr>
						 <td width="120">Server IP:</td>
						 <td><input type="text" name="logAddr"></td>
					  </tr>
					  <tr>
						 <td>Server UDP Port:</td>
						 <td><input type="text" name="logPort"></td>
					  </tr>
				   </table>
				</div>
				<hr align="left" class="sep" size="1" width="90%">
				<input type="button" class="button" onClick="on_submit()" value="Save/Apply">
				<input type="hidden" name="submit-url" value="/mgm_log_cfg_en.asp">
<script>
	on_updatectrl();
</script>			<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
		</div>
	</blockquote>
</body>

</html>
