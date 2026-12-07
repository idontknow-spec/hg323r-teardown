<html>
<! Copyright (c) Realtek Semiconductor Corp., 2003. All Rights Reserved. ->
<head>
<title>Multiple AP</title>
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
<script language="javascript" type="text/javascript"></script>
<script type="text/javascript" src="share.js"> </script>
<script language="JavaScript" type="text/javascript">
var wlan_idx=0 ;
var WiFiTest=0 ;
var val;
var virtual_wmm_enable=new Array();
var virtual_wlan_enable=new Array();
var virtual_access=new Array();
var aclist_index;
var user_wlan=0;
var mssid_num=3;
var fon=0;
var chanwid=3;
if (mssid_num >= 1) {
	val = 1;
	virtual_wmm_enable[1] = val;
}
if (mssid_num > 1) {
	val = 1;
	virtual_wmm_enable[2] = val;
}
if (mssid_num > 1) {
	val = 1;
	virtual_wmm_enable[3] = val;
}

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

function openWindow(url, windowName, wide, high) {
	if (document.all)
		var xMax = screen.width, yMax = screen.height;
	else if (document.layers)
		var xMax = window.outerWidth, yMax = window.outerHeight;
	else
		var xMax = 640, yMax=500;
	var xOffset = (xMax - wide)/2;
	var yOffset = (yMax - high)/3;

	var settings = 'width='+wide+',height='+high+',screenX='+xOffset+',screenY='+yOffset+',top='+yOffset+',left='+xOffset+', resizable=yes, toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes';
	window.open(url, windowName, settings);
}

function open_client_table(id)
{
	aclist_index = id;
	openWindow('/wlstatbl_vap_en.asp?id='+id, 'showWirelessClient', 700, 400);
}

function click_reset()
{
	for (i=1; i<=4; i++) {
		document.MultipleAP["wl_disable" + i].checked = (virtual_wlan_enable[i] ? true :  false);		
		UpdateVirtualStatus(document.MultipleAP, i);		
	}
}

function saveChanges(form, wlan_id)
{
	var idx;
 	for (idx=1; idx<=4; idx++) {
		if (form.elements["wl_disable"+idx].checked) {
			ssid = form.elements["wl_ssid"+idx];		
			if (ssid.value == "") {
				alert("SSID cannot be empty");
				ssid.value = ssid.defaultValue;
				ssid.focus();
				return false;
			}	   	
		}
		if(form.elements["wl_limitstanum"+idx].value == 1){
			if(!isNumber(form.elements["wl_stanum"+idx].value)){
				alert("Invalid Number");
				form.elements["wl_stanum"+idx].focus();
				return false;
			}
		}

	}
}

function enableVirtualWLAN(form, virtual_id)
{
	enableTextField(form.elements["wl_ssid"+virtual_id]);
	enableTextField(form.elements["wl_hide_ssid"+virtual_id]);
	enableTextField(form.elements["wl_wmm_capable"+virtual_id]);
	enableTextField(form.elements["wl_access"+virtual_id]);		
	enableTextField(form.elements["aclient"+virtual_id]);
	enableTextField(form.elements["wl_limitstanum"+virtual_id]);
	enableTextField(form.elements["wl_stanum"+virtual_id]);
	check_stanum(document.MultipleAP, virtual_id);
}

function disableVirtualWLAN(form, virtual_id)
{
	disableTextField(form.elements["wl_ssid"+virtual_id]);
	disableTextField(form.elements["wl_hide_ssid"+virtual_id]);
	disableTextField(form.elements["wl_wmm_capable"+virtual_id]);
	disableTextField(form.elements["wl_access"+virtual_id]);	
	disableTextField(form.elements["aclient"+virtual_id]);
	disableTextField(form.elements["wl_limitstanum"+virtual_id]);
	disableTextField(form.elements["wl_stanum"+virtual_id]);
}

function UpdateVirtualStatus(form, virtual_id)
{
	if (!form.elements["wl_disable"+virtual_id].checked)
		disableVirtualWLAN(form, virtual_id);
	else
		enableVirtualWLAN(form, virtual_id);
}

function check_stanum(form, virtual_id)
{
	if (form.elements["wl_limitstanum"+virtual_id].value == 0)
		disableTextField(form.elements["wl_stanum"+virtual_id]);
	else
		enableTextField(form.elements["wl_stanum"+virtual_id]);
}
function isConfigurable(admin)
{
	if(user_wlan)
	{
		admin = 0;
	}
	if(admin)
	{
		with ( document.forms[0] ) 
		{
			document.getElementById('ssid_isolation').className="gray_picture";
			document.getElementById('set_AP1').className="gray_picture";
			document.getElementById('set_AP2').className="gray_picture";
			document.getElementById('set_AP3').className="gray_picture";
			document.getElementById('submit').className="gray_picture";
			document.getElementById('button').className="gray_picture";
		}	
	}	
}
</script>
</head>

<body>
<blockquote>
<table border=0 width="700" cellspacing=0 cellpadding=0>
<tr><td>
 This page shows and updates the wireless setting for multiple APs.And Block the user between different ssid.
</td></tr>
    <tr><td><hr size=1 noshade align=top></td></tr>
<br>
</table>
<form action=/boaform/admin/formWlanMultipleAP method=POST name="MultipleAP">
	<!-- Added by Peichao.Li on 2018-07-11. For BUG#0003273. -->
	<table border=0 width="500" cellspacing=4 cellpadding=0>
	<tr id="ssid_isolation">
	<td width=150>Different SSID isolation:</td>
		<td width=350>
			<input type="radio" name='ssid_isolation_enable' value=0>off
			<input type="radio" name='ssid_isolation_enable' value=1>on
			<script>
				var ssid_isolation_en=0 ;
				if (ssid_isolation_en)
					document.MultipleAP.ssid_isolation_enable[1].checked=true;
				else
					document.MultipleAP.ssid_isolation_enable[0].checked=true;
			</script>
		</td> 
	</tr></table>
	<!-- End of BUG#0003273. -->
<input type="hidden" value="0" name="wlanIdx">		
<BR>
	 
<!--
	<tr>
		<td><b>:</b></td>
		<td><input type="radio" name="mbssid_block" value="disable" >&nbsp;&nbsp;
		<input type="radio" name="mbssid_block" value="enable" ></td>
	</tr>
-->
<table border='1' width="700"> 
<tr bgcolor=#7f7f7f>
   <td align="center"><font size=2><b>No.</b></td>
   <td align="center"><font size=2><b>Enable</b></td>
   <td align="center"><font size=2><b>SSID</b></td>
   <td align="center"><font size=2><b>Broadcast SSID</b></td>
   <td align="center"><font size=2><b>WMM</b></td>
   <td align="center"><font size=2><b>Block Relay</b></td>   
   <td id="wl_limit_stanum_div" align="center" ><font size=2><b>Client Limit</b></td>
   <td align="center"><font size=2><b>Active Client List</b></td>
</tr>

<tr id="set_AP1">
	<td height="25" bgcolor="#FFFFFF" align="center">AP1</td>
	<td height="25" align="center" bgcolor="#FFFFFF">
		<script type="text/javascript">
			var wlanDisabled = 1;
			if (wlanDisabled == "0") {
				document.write('<input type="checkbox" name="wl_disable1" value="ON" onClick="UpdateVirtualStatus(document.MultipleAP, 1)" checked="checked">');
			}
			else {
				document.write('<input type="checkbox" name="wl_disable1" value="ON" onClick="UpdateVirtualStatus(document.MultipleAP, 1)">');
			}
		</script>
	</td>
	<td height="25" align="center" bgcolor="#FFFFFF">
		<input type="text" name="wl_ssid1" size="10" maxlength="32" value="FTTH">
	</td>
	<td height="25" align="center" bgcolor="#FFFFFF">
		<select name=wl_hide_ssid1>
			<option value="1">Disabled</option>
			<option value="0">Enabled</option>
		</select>
	</td>
	
	<td height="25" align="center" bgcolor="#FFFFFF">
		<select name=wl_wmm_capable1>
			<option value="0">Disabled</option>
			<option value="1">Enabled</option>
			<script>
				if (virtual_wmm_enable[1])
					document.MultipleAP.elements["wl_wmm_capable1"].selectedIndex=1;
				else
					document.MultipleAP.elements["wl_wmm_capable1"].selectedIndex=0;
			</script>
		</select>
	</td>
	<td height="25" align="center" bgcolor="#FFFFFF">
		<select name=wl_access1>
			<option value="0">Disabled</option>
			<option value="1">Enabled</option>
		</select>
	</td>
	<td id="wl_limit_stanum_div1" style="display:none;white-space:nowrap" height="25" bgcolor="#FFFFFF">
		<select name=wl_limitstanum1 onChange="check_stanum(document.MultipleAP, 1)">
			<option value="0">Disabled</option>
			<option value="1">Enabled</option>
		</select>
		<input type="text" name="wl_stanum1" size="8" maxlength="2">
	</td>	
	<td height="25" align="center" bgcolor="#FFFFFF">
		<input type="hidden" value="1" name="vap">	
		<input type="button" value="Show" name="aclient1" onClick="open_client_table(1);">
      </td>
</tr>
<script>
  if (mssid_num == 1) {
	document.write("</table>\n");
	document.write("<span id = \"hide_div\" class = \"off\">\n");
	document.write("<table border=\"1\" width=700>\n");
  }
</script>
<tr id="set_AP2">
	<td height="25" bgcolor="#FFFFFF" align="center">AP2</td>
	<td height="25" align="center" bgcolor="#FFFFFF">
		<script type="text/javascript">
			var wlanDisabled = 1;
			if (wlanDisabled == "0") {
				document.write('<input type="checkbox" name="wl_disable2" value="ON" onClick="UpdateVirtualStatus(document.MultipleAP, 2)" checked="checked">');
			}
			else {
				document.write('<input type="checkbox" name="wl_disable2" value="ON" onClick="UpdateVirtualStatus(document.MultipleAP, 2)">');
			}
		</script>
	</td>
	<td height="25" align="center" bgcolor="#FFFFFF">
		<input type="text" name="wl_ssid2" size="10" maxlength="32" value="FTTH">
	</td>
	<td height="25" align="center" bgcolor="#FFFFFF">
		<select name=wl_hide_ssid2>
			<option value="1">Disabled</option>
			<option value="0">Enabled</option>
		</select>
	</td>
	<td height="25" align="center" bgcolor="#FFFFFF">
		<select name=wl_wmm_capable2>
			<option value="0">Disabled</option>
			<option value="1">Enabled</option>
			<script>
				if (virtual_wmm_enable[2])
					document.MultipleAP.elements["wl_wmm_capable2"].selectedIndex=1;
				else
					document.MultipleAP.elements["wl_wmm_capable2"].selectedIndex=0;
			</script>
		</select>
	</td>
	<td height="25" align="center" bgcolor="#FFFFFF">
		<select name=wl_access2>
			<option value="0">Disabled</option>
			<option value="1">Enabled</option>
		</select>
	</td>	
	<td id="wl_limit_stanum_div2" style="display:none;white-space:nowrap" height="25" bgcolor="#FFFFFF">
		<select name=wl_limitstanum2 onChange="check_stanum(document.MultipleAP, 2)">
			<option value="0">Disabled</option>
			<option value="1">Enabled</option>
		</select>
		<input type="text" name="wl_stanum2" size="8" maxlength="2">
	</td>
	<td height="25" align="center" bgcolor="#FFFFFF">
		<input type="button" value="Show" name="aclient2" onClick="open_client_table(2);">
      </td>
</tr>
<tr id="set_AP3">
	<td height="25" bgcolor="#FFFFFF" align="center">AP3</td>
	<td height="25" align="center" bgcolor="#FFFFFF">
		<script type="text/javascript">
			var wlanDisabled = 1;
			if (wlanDisabled == "0") {
				document.write('<input type="checkbox" name="wl_disable3" value="ON" onClick="UpdateVirtualStatus(document.MultipleAP, 3)" checked="checked">');
			}
			else {
				document.write('<input type="checkbox" name="wl_disable3" value="ON" onClick="UpdateVirtualStatus(document.MultipleAP, 3)">');
			}
		</script>
	</td>
	<td height="25" align="center" bgcolor="#FFFFFF">
		<input type="text" name="wl_ssid3" size="10" maxlength="32" value="FTTH">
	</td>
	<td height="25" align="center" bgcolor="#FFFFFF">
		<select name=wl_hide_ssid3>
			<option value="1">Disabled</option>
			<option value="0">Enabled</option>
		</select>
	</td>
	<td height="25" align="center" bgcolor="#FFFFFF">
		<select name=wl_wmm_capable3>
			<option value="0">Disabled</option>
			<option value="1">Enabled</option>
			<script>
				if (virtual_wmm_enable[3])
					document.MultipleAP.elements["wl_wmm_capable3"].selectedIndex=1;
				else
					document.MultipleAP.elements["wl_wmm_capable3"].selectedIndex=0;
			</script>
		</select>
	</td>
	<td height="25" align="center" bgcolor="#FFFFFF">
		<select name=wl_access3>
			<option value="0">Disabled</option>
			<option value="1">Enabled</option>
		</select>
	</td>	
	<td id="wl_limit_stanum_div3" style="display:none;white-space:nowrap" height="25" bgcolor="#FFFFFF">
		<select name=wl_limitstanum3 onChange="check_stanum(document.MultipleAP, 3)">
			<option value="0">Disabled</option>
			<option value="1">Enabled</option>
		</select>
		<input type="text" name="wl_stanum3" size="8" maxlength="2">
	</td>
	<td height="25" align="center" bgcolor="#FFFFFF">
		<input type="button" value="Show" name="aclient3" onClick="open_client_table(3);">
      </td>
</tr>
<script>
  if (fon == 1) {
	document.write("</table>\n");
	document.write("<span id = \"hide_div\" class = \"off\">\n");
	document.write("<table border=\"1\" width=700>\n");
  }
</script>
<script>
	document.MultipleAP.elements["wl_hide_ssid1"].selectedIndex = 1;
document.MultipleAP.elements["wl_access1"].selectedIndex = 0;
document.getElementById("wl_limit_stanum_div1").style.display = "";
document.MultipleAP.elements["wl_limitstanum1"].selectedIndex = 0;
document.MultipleAP.elements["wl_hide_ssid2"].selectedIndex = 1;
document.MultipleAP.elements["wl_access2"].selectedIndex = 0;
document.getElementById("wl_limit_stanum_div2").style.display = "";
document.MultipleAP.elements["wl_limitstanum2"].selectedIndex = 0;
document.MultipleAP.elements["wl_hide_ssid3"].selectedIndex = 1;
document.MultipleAP.elements["wl_access3"].selectedIndex = 0;
document.getElementById("wl_limit_stanum_div3").style.display = "";
document.MultipleAP.elements["wl_limitstanum3"].selectedIndex = 0;
document.getElementById("wl_limit_stanum_div").style.display = "";
	
	for (i=1; i<=mssid_num; i++)
		UpdateVirtualStatus(document.MultipleAP, i);

	if (mssid_num == 1 || fon == 1) {
		document.write("</table>\n");
		document.write("</span>\n");
		document.write("<table border=\"1\" width=700>\n");
	}	
</script>

</table>									
<p></p>
<input type="hidden" value="/wlmultipleap_en.asp" name="submit-url">
  <input type="submit" id="submit" value="Apply Changes" name="save" onClick="return saveChanges(document.MultipleAP, wlan_idx)">&nbsp;&nbsp;
  <input type="button" id="button" value="Reset" name="reset1" onClick="click_reset();">&nbsp;&nbsp;  
  <!-- <input type="button" value=" Close " name="close" onClick="javascript: window.close();"> -->
<script>
	var userType=0;
	isConfigurable(userType);
	check_user_page_ctrl();
</script>
<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
</blockquote>
</body>

</html>
