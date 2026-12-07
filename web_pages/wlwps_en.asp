<html>
<! Copyright (c) Realtek Semiconductor Corp., 2007. All Rights Reserved. ->
<head>
<title>Wi-Fi Protected Setup</title>
<style type=text/css>
@import url(/style/default.css);
</style>
<script type="text/javascript" src="share.js"> </script>
<style>
.on {display:on}
.off {display:none}
</style>
<script>
var wps20;
var wps_version_configurable;
var isClient;
var isConfig;
var hidden_ssid=0;
var wpa_cipher=1;
var wpa2_cipher=2;
var encrypt=6;						
var enable1x=0;
var wpa_auth=2;
var mode=0;
var is_adhoc=0;
var autolockdown_stat=0;
var wpsUseVersion=0;
var user_wlan=0;
var warn_msg1='WPS was disabled automatically because wireless mode setting could not be supported. ' +
				'You need go to Wireless/Basic page to modify settings to enable WPS.';
var warn_msg2='WPS was disabled automatically because Radius Authentication could not be supported. ' +
				'You need go to Wireless/Security page to modify settings to enable WPS.';
var warn_msg3="PIN number was generated. You have to click \'Apply Changes\' button to make change effectively.";
var warn_msg4='WPS was disabled automatically because broadcast SSID is disabled. ' +
				'You need go to Wireless/Advanced Settings page to modify settings to enable WPS.';
var warn_msg5='WPS was disabled automatically because Encryption type could not be WEP. ' +
				'You need go to Wireless/Security page to modify settings to enable WPS.';
var warn_msg6='WPS was disabled automatically because WPA only or TKIP only is not supported. ' +
				'You need go to Wireless/Security page to modify settings to enable WPS.';
var disable_all=0;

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

function noenter(e)
{
	if (window.event)	//IE
		return !(e.keyCode == 13);
	else if (e.which)	//Netscape/Firefox/Opera
		return !(e.which == 13);
}

function triggerPBCClicked()
{
  	return true;
}

// WPS2DOTX , for brute force attack unlock
function unlockdownClicked()
{	
	return true;
}

function triggerPINClicked()
{
	return(saveChangesWPS(document.formWsc));	
}

function compute_pin_checksum(val)
{
	var accum = 0;	
	var code = parseInt(val)*10;

	accum += 3 * (parseInt(code / 10000000) % 10); 
	accum += 1 * (parseInt(code / 1000000) % 10); 
	accum += 3 * (parseInt(code / 100000) % 10); 
	accum += 1 * (parseInt(code / 10000) % 10);
	accum += 3 * (parseInt(code / 1000) % 10);
	accum += 1 * (parseInt(code / 100) % 10);
	accum += 3 * (parseInt(code / 10) % 10); 
	accum += 1 * (parseInt(code / 1) % 10);	
	var digit = (parseInt(accum) % 10);
	return ((10 - digit) % 10);
}

function genPinClicked()
{
	var num_str="1";
	var rand_no;
	var num;

	while (num_str.length != 7) {
		rand_no = Math.random()*1000000000;	
		num = parseInt(rand_no, 10);
		num = num%10000000;
		num_str = num.toString();
	}
	
	num = num*10 + compute_pin_checksum(num);
	num = parseInt(num, 10);	
	document.formWsc.elements["localPin"].value = num; 
	alert(warn_msg3);
}

function validate_pin_code(code)
{
	var accum=0;

	accum += 3 * (parseInt(code / 10000000) % 10); 
	accum += 1 * (parseInt(code / 1000000) % 10); 
	accum += 3 * (parseInt(code / 100000) % 10); 
	accum += 1 * (parseInt(code / 10000) % 10);
	accum += 3 * (parseInt(code / 1000) % 10);
	accum += 1 * (parseInt(code / 100) % 10);
	accum += 3 * (parseInt(code / 10) % 10); 
	accum += 1 * (parseInt(code / 1) % 10);
	return (0 == (accum % 10));	
}

function check_pin_code(str)
{
	var i;
	var code_len;
		
	code_len = str.length;
	if (code_len != 8 && code_len != 4)
		return 1;

	for (i=0; i<code_len; i++) {
		if ((str.charAt(i) < '0') || (str.charAt(i) > '9'))
			return 2;
	}

	if (code_len == 8) {
		var code = parseInt(str, 10);
		if (!validate_pin_code(code))
			return 3;
		else
			return 0;
	}
	else
		return 0;
}

function setPinClicked(form)
{
	var ret;
	var str = form.elements["peerPin"].value;
	form.elements["peerPin"].value = str.replace(/[(\s)-]/g, "");

	ret = check_pin_code(form.elements["peerPin"].value);
	if (ret == 1) {
		alert('Invalid Enrollee PIN length! The device PIN is usually four or eight digits long');
		form.peerPin.focus();		
		return false;
	}
	else if (ret == 2) {
		alert('Invalid Enrollee PIN! Enrollee PIN must be numeric digits');
		form.peerPin.focus();		
		return false;
	}
	else if (ret == 3) {
		if ( !confirm('Checksum failed! Use PIN anyway') ) {
			form.peerPin.focus();
			return false;
  		}
	}	
	return true;
}


function checkWPSstate(form)
{
	if (autolockdown_stat && !form.elements["disableWPS"].checked) {
		enableButton(form.elements["unlockautolockdown"]);		
	}else{
		disableButton(form.elements["unlockautolockdown"]);
	}  
	if (disable_all || form.elements["wlanDisabled"].value == "ON") {
		disableCheckBox(form.elements["disableWPS"]);
		disableButton(form.elements["save"]);
		disableButton(form.elements["reset"]);  
	}
	if (disable_all || form.elements["disableWPS"].checked || form.elements["wlanDisabled"].value == "ON") {	 	
	 	disableTextField(form.elements["localPin"]);	 	
	 	disableTextField(form.elements["peerPin"]);
	 	disableButton(form.elements["setPIN"]);
		disableButton(form.elements["triggerPIN"]);	 	
		disableButton(form.elements["triggerPBC"]);
		disableButton(form.elements["genPIN"]);
  	}
	else {
		enableTextField(form.elements["localPin"]);
		enableTextField(form.elements["peerPin"]);
	 	enableButton(form.elements["setPIN"]);
		enableButton(form.elements["genPIN"]);
		enableButton(form.elements["triggerPIN"]);		
		enableButton(form.elements["triggerPBC"]);
	}
	disableRadioGroup(form.elements["config"]);	 
	return true;
}

function saveChangesWPS(form)
{
	var wps_enc_status;
	var str = form.elements["localPin"].value;
	form.elements["localPin"].value = str.replace(/[(\s)-]/g, "");
	
	ret = check_pin_code(form.elements["localPin"].value);
	if (ret == 1) {
		alert('Invalid PIN length! The device PIN is usually four or eight digits long');
		form.localPin.focus();
		return false;
	}
	else if (ret == 2) {
		alert('Invalid PIN! The device PIN must be numeric digits');
		form.localPin.focus();		
		return false;
	}
	else if (ret == 3) {
		alert('Invalid PIN! Checksum error');
		form.localPin.focus();		
		return false;
	}  	

	if (wps20 && wpsUseVersion != 0)
	{
	    wps_enc_status = check_wps_enc(encrypt, enable1x, wpa_auth, hidden_ssid, wpa_cipher, wpa2_cipher, wps20);
	}
	else
	{
		wps_enc_status = check_wps_enc(encrypt, enable1x, wpa_auth, hidden_ssid, wpa_cipher, wpa2_cipher, wpsUseVersion);
	}
	if (wps_enc_status) {
		alert('WPS2.0 does not support this encryption mode');
		return false;
	}
   	return true;
}

function updatewpsUseVersionIndex()
{
	wpsUseVersion=document.formWsc.wpsUseVersion.selectedIndex;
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
			document.getElementById('disable_WPS').className="gray_picture";
			document.getElementById('start_PIN').className="gray_picture";
			document.getElementById('PIN').className="gray_picture";
			document.getElementById('Self_PIN').className="gray_picture";
			document.getElementById('PBC').className="gray_picture";
			document.getElementById('apply').className="gray_picture";
		}	
	}	
}
</script>
</head>

<body>
<blockquote>
<h2>=Wi-Fi Protected Setup=</h2>

<form action=/boaform/formWsc method=POST name="formWsc">
<table border=0 width="500" cellspacing=4 cellpadding=0>
<tr><td><font size=2>
 Wifi Wps Setup
</font></td></tr>
<tr><td><hr size=1 noshade align=top><td></tr>
</table>

<table border=0 width="500" cellspacing=4 cellpadding=0>
	<input type=hidden name="wlanDisabled" value="OFF">
<script>
    isClient=0;  
	wps20 = 1;

	wps_version_configurable = 0;

	if (mode == 0 || mode == 3)
	{
		if (wps20)
		{
		    disable_all = check_wps_enc(encrypt, enable1x, wpa_auth, hidden_ssid, wpa_cipher, wpa2_cipher, wpsUseVersion);
		}
		else
		{
			disable_all = check_wps_enc(encrypt, enable1x, wpa_auth, hidden_ssid, wpa_cipher, wpa2_cipher, wps20);
		}
	} else {
		disable_all = check_wps_wlanmode(mode, is_adhoc);
	}
</script>
<tr id="disable_WPS">
  <td width="100%" colspan=3><font size=2><b>
   	<input type="checkbox" name="disableWPS" value="ON"  ONCLICK="checkWPSstate(document.formWsc)">&nbsp;&nbsp;Disable Wps
  </td>
</tr>
<script>
  if (isClient) {
	document.write("</table>\n");
	document.write("<span id = \"hide_div\" class = \"off\">\n");
	document.write("<table border=\"0\" width=500>\n");
  }
</script>
<tr>
  <td width="40%"><font size="2"><b>WPS Status:</b></font></td>  
  <td width="60%"><font size="2">
	  <input type="radio" name="config" value="on" checked>Configured&nbsp;&nbsp;
	  <input type="radio" name="config" value="off" >Unconfigured
	</font></td>  
</tr>
<script>
  if (isClient) {
	document.write("</table>\n");
	document.write("</span>\n");
	document.write("<table border=\"0\" width=500>\n");
  }
</script>
<script>
  if (wps20 && wps_version_configurable)
  	document.write("<tr>");
  else
  	document.write("<tr style=\"display: none;\">");
</script>
  <td width="40%"><font size="2"><b>WPS Version:</b></font></td>  
  <td width="60%"><font size="2">
	  <select size="1" name="wpsUseVersion" onChange="updatewpsUseVersionIndex()"><option value=0>V1</option>
<option value=1>V2</option>
</select>
	  <SCRIPT>document.formWsc.wpsUseVersion.selectedIndex = wpsUseVersion;</SCRIPT>
	</font></td>  
</tr>
<!-- for brute force attack unlock --> 
<tr style="display: none">
  <td width="40%"><font size="2"><b>Auto-lock-down state:</b></font></td>
  <td width="60%"><font size="2">  	
<script>
  if (autolockdown_stat) {
	document.write("Locked");
  }else{
	document.write("Unlocked");  
  }
</script> 
	&nbsp;&nbsp;
  	<input type="submit" value="Unlock" name="unlockautolockdown" onClick="return unlockdownClicked()">
	</font></td>  
</tr>
<tr id="Self_PIN">
  <td width="40%"><font size="2"><b>Self-PIN Number:</b></font></td>
  <td width="60%"><font size="2"><input type="text" name="localPin" size="12" maxlength="10" onkeypress="return noenter(event)" value=73767688>
  	&nbsp;&nbsp;<input type="button" value="Regenerate PIN" name="genPIN" onClick="return genPinClicked()"></td>
</tr>

<script>
  if (!isClient) {
	document.write("</table>\n");
	document.write("<span id = \"hide_div\" class = \"off\">\n");
	document.write("<table border=\"0\" width=500>\n");
  }
</script>
<tr id="start_PIN">
  <td width="40%"><font size="2"><b>PIN Configuration:</b></font></td> 
  <td width="60%"><font size="2">
  	<input type="submit" value="Start PIN" name="triggerPIN" onClick="return triggerPINClicked()"></td>
	</font></td>  
</tr>
<script>
  if (!isClient) {
	document.write("</table>\n");
	document.write("</span>\n");
	document.write("<table border=\"0\" width=500>\n");
  }
</script>

<tr id="PBC">
  <td width="40%"><font size="2"><b>Push Button Configure:</b></font></td> 
  <td width="60%"><font size="2">
  	<input type="submit" value="Start PBC" name="triggerPBC" onClick="return triggerPBCClicked()"></td>
	</font></td>  
</tr>

<input type="hidden" value="/wlwps_en.asp" name="submit-url">
<tr id="apply">
   <td width="100%" colspan="2"  height=40><input type="submit" value="Apply Changes" name="save" onClick="return saveChangesWPS(document.formWsc)">&nbsp;&nbsp;
		<input type="reset" value="Reset" name="reset"></td>
</tr>

 <script>
 	if (disable_all) {
		 document.write("<tr><td colspan=\"2\" height=\"55\"><font size=2><em>");
	   	if (disable_all == 1)     
   			document.write(warn_msg1);
	   	else if(disable_all == 2)
	   		document.write(warn_msg2);
		else if(disable_all == 4)
	   		document.write(warn_msg4);
		else if(disable_all == 5)
	   		document.write(warn_msg5);
		else if(disable_all == 6)
	   		document.write(warn_msg6);
		document.write("</td></tr>"); 	   	
 	}
</script>   	

</table>

<script>
    isConfig=1;
	if (isClient || !isConfig)
		document.write("<span id = \"hide_div\" class = \"off\">\n");
</script>
<table border='0' width="500">
<tr><td><font size=2><b>Currount Key Info:</b></td></tr>
<table border='1' width="500">
<tr bgcolor=#7f7f7f>
   <td width="30%"><font size=2><b>Authentication</b></td>
   <td width="20%"><font size=2><b>Encryption</b></td>
   <td width="50%"><font size=2><b>Key</b></td>
</tr>

<tr>
   <td width="30%"><font size=2>
     WPA2-Mixed PSK</td>
   <td width="20%"><font size=2>
     TKIP+AES</td>
   <td width="50%"><font size=2>
     20252026</td>
</tr>
</table><br></table>

<script>
  if (isClient || !isConfig) {
	document.write("</span>\n");
	document.write("<table border=\"0\" width=500>\n");
  }      
  if (isClient)
	document.write("<span id = \"hide_div\" class = \"off\">\n");
</script>
<table border=0 width="500" cellspacing=4 cellpadding=0>
  <tr><td><hr size=1 noshade align=top></td></tr>
</table>
<table border=0 width="500" cellspacing=4 cellpadding=0>
<tr id="PIN">
  <td width="40%"><font size="2"><b>Client PIN Number:</b></font></td>
  <td width="60%"><font size="2"><input type="text" name="peerPin" size="12" maxlength="10" onkeypress="return noenter(event)" value="">
  	&nbsp;&nbsp;<input type="submit" value="Start PIN" name="setPIN" onClick="return setPinClicked(document.formWsc)">
	<input type="hidden" name="wlan_idx" value=0>
  	</td>
</tr>
</table>
<script>
	var userType=0;
	isConfigurable(userType);
	if (isClient)
		document.write("</span>\n");
	checkWPSstate(document.formWsc);
	check_user_page_ctrl();
</script>


  
<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
</blockquote>
</body>

</html>
