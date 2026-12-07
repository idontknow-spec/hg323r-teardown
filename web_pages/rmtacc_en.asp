<html>
<! Copyright (c) Realtek Semiconductor Corp., 2003. All Rights Reserved. ->
<head>
<title>Common port access control</title>
<META http-equiv=content-type content="text/html; charset=gbk">
<script type="text/javascript" src="share.js">
</script>

<script>
/* Modified by Slim for bug#0003409 */
function addClick()
{
	dTelnet = getDigit(document.acc.w_telnet_port.value, 1);
	dFtp = getDigit(document.acc.w_ftp_port.value, 1);
	dWeb = getDigit(document.acc.w_web_port.value, 1);
	dHttps = getDigit(document.acc.w_https_port.value, 1);
	if (dTelnet == dFtp || dTelnet == dWeb || dTelnet ==dHttps) {
		alert("The port number has been controled");
		document.acc.w_telnet_port.focus();
		return false;
	}
	if (dFtp == dWeb || dFtp == dHttps) {
		alert("The port number has been controled");
		document.acc.w_ftp_port.focus();
		return false;
	}
	if (dWeb == dHttps) {
		alert("The port number has been controled");
		document.acc.w_web_port.focus();
		return false;
	}
	
	if (document.acc.w_telnet.checked) {
		if (document.acc.w_telnet_port.value=="") {
			alert("Please enter a value of 1-65535");
			document.acc.w_telnet_port.focus();
			return false;
		}
		if ( validateKey( document.acc.w_telnet_port.value ) == 0 ) {
			alert("Please enter a number");
			document.acc.w_telnet_port.focus();
			return false;
		}
		//d1 = getDigit(document.acc.w_telnet_port.value, 1);
		//if (d1 > 65535 || d1 < 1) {
		if (dTelnet > 65535 || dTelnet < 1) {
			alert("Please enter a value of 1-65535");
			document.acc.w_telnet_port.focus();
			return false;
		}
		if (checkIP(document.acc.w_telnet_ip)==false){
			return false;
		}
	}

	if (document.acc.w_ftp.checked) {
		if (document.acc.w_ftp_port.value=="") {
			alert("Please enter a value of 1-65535");
			document.acc.w_ftp_port.focus();
			return false;
		}
		if ( validateKey( document.acc.w_ftp_port.value ) == 0 ) {
			alert("Please enter a number");
			document.acc.w_ftp_port.focus();
			return false;
		}
		//d1 = getDigit(document.acc.w_ftp_port.value, 1);
		//if (d1 > 65535 || d1 < 1) {
		if (dFtp > 65535 || dFtp < 1) {
			alert("Please enter a value of 1-65535");
			document.acc.w_ftp_port.focus();
			return false;
		}
		if (checkIP(document.acc.w_ftp_ip)==false){
			return false;
		}
	}

	if (document.acc.w_web.checked) {
		if (document.acc.w_web_port.value=="") {
			alert("Please enter a value of 1-65535");
			document.acc.w_web_port.focus();
			return false;
		}
		if ( validateKey( document.acc.w_web_port.value ) == 0 ) {
			alert("Please enter a number");
			document.acc.w_web_port.focus();
			return false;
		}
		//d1 = getDigit(document.acc.w_web_port.value, 1);
		//if (d1 > 65535 || d1 < 1) {
		if (dWeb > 65535 || dWeb < 1) {
			alert("Please enter a value of 1-65535");
			document.acc.w_web_port.focus();
			return false;
		}
		if (checkIP(document.acc.w_web_ip)==false){
			return false;
		}
	}
	if (document.acc.w_https.checked) {
		if (document.acc.w_https_port.value=="") {
			alert("Please enter a value of 1-65535");
			document.acc.w_https_port.focus();
			return false;
		}
		if ( validateKey( document.acc.w_https_port.value ) == 0 ) {
			alert("Please enter a number");
			document.acc.w_https_port.focus();
			return false;
		}
		if (dHttps > 65535 || dHttps < 1) {
			alert("Please enter a value of 1-65535");
			document.acc.w_https_port.focus();
			return false;
		}
		if (checkIP(document.acc.w_https_ip)==false){
			return false;
		}
	}
	if (document.acc.w_tftp.checked){
		if (checkIP(document.acc.w_tftp_ip)==false){
			return false;
		}
	}
	if (document.acc.w_icmp.checked){
		if (checkIP(document.acc.w_icmp_ip)==false){
			return false;
		}
	}
	return true;
}	
function checkIP(ip)
{
	if (ip.value != ""){

		for (var i=0; i<ip.value.length; i++) 
		{
			 if ( (ip.value.charAt(i) >= '0' && ip.value.charAt(i) <= '9') || (ip.value.charAt(i) == '.' ) || (ip.value.charAt(i) == '/' ))
			 	continue;
			 else
			 {
				alert("Invalid IP address value. It should be the decimal number (0-9).");
				ip.value = ip.defaultValue;
				ip.focus();
				return false;
			 }
			 	
		}
	
		if( IsLoopBackIP( ip.value)==1 ) {
			alert("Invalid IP address.");
			ip.value = ip.defaultValue;	// Jenny,  Buglist B058, backward default value
			ip.focus();
			return false;
		}
	
		if ( !checkDigitRange(ip.value,1,0,255) ) {
			alert('Invalid IP address range in 1st digit. It should be 0-255.');
			ip.value = ip.defaultValue;
			ip.focus();
			return false;
		}
		if ( !checkDigitRange(ip.value,2,0,255) ) {
			alert('Invalid IP address range in 2nd digit. It should be 0-255.');
			ip.value = ip.defaultValue;
			ip.focus();
			return false;
		}
		if ( !checkDigitRange(ip.value,3,0,255) ) {
			alert('Invalid IP address range in 3rd digit. It should be 0-255.');
			ip.value = ip.defaultValue;
			ip.focus();
			return false;
		}
		if ( !checkDigitRange(ip.value,4,1,254) ) {
			alert('Invalid IP address range in 4th digit. It should be 1-254.');
			ip.value = ip.defaultValue;
			ip.focus();
			return false;
		}
		if ( checkDigitRange(ip.value,5,0,9999999)  ) {
			alert("Invalid IP address.");
			ip.value = ip.defaultValue;
			ip.focus();
			return false;
		}
	}
	return true;
}
/* End of bug#0003409 */
</script>
</head>

<body>
<blockquote>
<table border=0 width=500 cellspacing=4 cellpadding=0>
<tr><td colspan=4><font size=2>
<br>
This page configures the access control of common ports on the upstream and downstream directions.
<br>
If you need to control other ports, please configure on the page of port filter. 
<br>
If WAN access is enable and Specific IP is available, ONT should only allow Specific IP access. 
<br>
If WAN access is enable and Specific IP is NULL, ONT should allow all IP access. 
</font></td></tr>

<tr><td><hr size=1 noshade align=top></td></tr>
</table>
<form action=/boaform/formSAC method=POST name=acc>
<table border=0 cellpadding=1 cellspacing=0>
<tr>
	<td width=80 align=left><font size=2><b>Service Name</b></td>
	<td width=80 align=center><font size=2><b>LAN</b></td>
	<td width=80 align=center><font size=2><b>WAN</b></td>
	<td width=80 align=center><font size=2><b>WAN PORT</b></td>
	<td width=80 align=center><font size=2><b>Specific IP</b></td> <!-- Added by Slim for bug#0003409 -->
</tr>
<tr>
<td align=left >Telnet</td>
<td align=center><input type=checkbox name=l_telnet value=1></td>
<td align=center><input type=checkbox name=w_telnet value=1></td>
<td align=center><input type=text size=5 name=w_telnet_port></td>
<td align=center><input type=text size=18 name=w_telnet_ip></td>
</tr>
<tr>
<td align=left >Ftp</td>
<td align=center><input type=checkbox name=l_ftp value=1></td>
<td align=center><input type=checkbox name=w_ftp value=1></td>
<td align=center><input type=text size=5 name=w_ftp_port></td>
<td align=center><input type=text size=18 name=w_ftp_ip></td>
</tr>
<tr>
<td align=left >Http</td>
<td align=center><input type=checkbox name=l_web value=1></td>
<td align=center><input type=checkbox name=w_web value=1></td>
<td align=center><input type=text size=5 name=w_web_port></td>
<td align=center><input type=text size=18 name=w_web_ip></td>
</tr>
<tr>
<td align=left >HTTPS</td>
<td align=center><input type=checkbox name=l_https value=1></td>
<td align=center><input type=checkbox name=w_https value=1></td>
<td align=center><input type=text size=5 name=w_https_port></td>
<td align=center><input type=text size=18 name=w_https_ip></td>
</tr>
<tr>
<td align=left >Secure Shell(SSH)</td>
<td align=center><input type=checkbox name=l_ssh value=1></td>
<td align=center><input type=checkbox name=w_ssh value=1></td>
<td align=center><input type=text size=5 name=w_ssh_port></td>
<td align=center><input type=text size=18 name=w_ssh_ip></td>
</tr>
<tr>
<td align=left >Tftp</td>
<td align=center><input type=checkbox name=l_tftp value=1></td>
<td align=center><input type=checkbox name=w_tftp value=1></td>
<td></td>
<td align=center><input type=text size=18 name=w_tftp_ip></td>
</tr>
<tr>
<td align=left >Ping</td>
<td align=center><input type=checkbox name=l_icmp checked disabled></td>
<td align=center><input type=checkbox name=w_icmp value=1></td>
<td></td>
<td align=center><input type=text size=18 name=w_icmp_ip></td>
</tr>

</table>
<br>
<tr>
	<td><input type="submit" value="Apply" name="set" onClick="return addClick()"></td>
	<td><input type="hidden" value="/rmtacc_en.asp" name="submit-url"></td>
</tr>
<script>
	document.acc.l_ftp.checked=true;
document.acc.l_tftp.checked=true;
document.acc.l_web.checked=true;
document.acc.l_https.checked=true;
document.acc.w_ssh_port.value=22;
document.acc.w_telnet_port.value=23;
document.acc.w_ftp_port.value=21;
document.acc.w_web_port.value=80;
document.acc.w_https_port.value=443;

</script>
<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
</blockquote>
</body>
</html>
