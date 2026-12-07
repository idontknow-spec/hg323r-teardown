<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<html>
<head>
<title>HG323R-TIME SERVER</title>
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
<script language="javascript" type="text/javascript">

var ntpServers = new Array();

ntpServers.push("clock.fmt.he.net");
ntpServers.push("clock.nyc.he.net");
ntpServers.push("clock.sjc.he.net");
ntpServers.push("clock.via.net");
ntpServers.push("ntp1.tummy.com");
ntpServers.push("time.cachenetworks.com");
ntpServers.push("time.nist.gov");

function ntpChange(optionlist, textbox)
{
	textbox.disabled = (optionlist.value == "Other") ? false : true;
}

function ntpEnblChange()
{
	if (document.forms[0].ntpEnabled.checked)
		status = 'visible';
	else
		status = 'hidden';

	if (document.getElementById)
		document.getElementById('ntpConfig').style.visibility = status;
	else if (!document.layers)
		document.all.ntpConfig.style.visibility = status;
}

function writeNtpList(select, other, server, needed)
{
	var flag = 0;

	if (!needed)
		select.add(new Option("None"));

	for (var i = 0; i < ntpServers.length; i++) {
		if (server.value == ntpServers[i]) {
			select.add(new Option(ntpServers[i], ntpServers[i], true, true));
			flag = 1;
		} else {
			select.add(new Option(ntpServers[i]));
		}
	}

	if (flag || !needed && server.value.length == 0) {
		select.add(new Option("Other"));
		other.disabled = true;
		other.value = "";
	} else {
		select.add(new Option("Other", "Other", true, true));
		other.disabled = false;
		other.value = server.value;
	}
}

function if_typeChange()
{
	var if_type = document.forms[0].if_type.value;
	var if_wan = document.forms[0].if_wan;
	var keyword, i;

	switch (if_type) {
		case "0":
			keyword = "INTERNET";
			break;
		case "1":
			keyword = "VOICE";
			break;
		case "2":
			keyword = "TR069";
			break;
		case "3":
		default:
			keyword = "Other";
			break;
	}

	for (i = 0; i < if_wan.options.length; i++) {
		if (if_wan.options[i].text.search(keyword) == -1) {
			//if_wan.options[i].style.display = "none";		//this is not workable with IE
			if_wan.options[i].disabled = true;
		} else {
			//if_wan.options[i].style.display = "block";
			if_wan.options[i].disabled = false;
		}
	}

	/* deselect when the previous selected interface does not match the new selected if_type */
	if (if_wan.selectedIndex == -1 || (if_wan.selectedIndex >= 0 && if_wan.options[if_wan.selectedIndex].text.search(keyword) == -1))
	{
		if_wan.selectedIndex = -1;

		/* Find first available interface */
		for (i = 0; i < if_wan.options.length; i++)
		{
			if (if_wan.options[i].text.search(keyword) > 0)
				if_wan.selectedIndex = i;
		}
	}
}

/********************************************************************
**          on document submit
********************************************************************/
function on_submit()
{
	var select1 = document.getElementById("ntpServerHost1");
	var srv1 = select1.options[select1.selectedIndex].text;
	var select2 = document.getElementById("ntpServerHost2");
	var srv2 = select2.options[select2.selectedIndex].text;
	with (document.forms[0]) {
		if (ntpEnabled.checked) {
			if (srv1 == "Other") {
				if (ntpServerOther1.value.length == 0) {	// == Other
					alert
					    ('Primary NTP Server is set to OTHER，but OTHER is null');
					return;
				} else {
					server1.value = document.timeZone.ntpServerOther1.value;
				}
			} else {
				server1.value = srv1;
			}

			if (srv2 == "Other") {
				if (ntpServerOther2.value.length == 0) {	// == Other
					alert
					    ('Secondary NTP Server is set to OTHER，but OTHER is null');
					return;
				} else {
					server2.value = ntpServerOther2.value;
				}
			} else {
				if (ntpServerHost2.selectedIndex > 0)
					server2.value = srv2;
				else
					server2.value = "";
			}

			if (interval.value == 0) {
				alert("Interval Time should not be 0。");
				return;
			}
		}
	}
}
</script>
</head>

<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000">
	<blockquote>
	<div align="left" style="padding-left:20px; padding-top:10px">
	  <form action=/boaform/admin/formTimezone method=POST name="timeZone" id="timeZone" >
		<b>Time Settings</b><br><br>
		Configure your router's time on this page<br><br>
		<table>
			<tr>
			  <td width='150'>Current Date and Time:</td>
			  <td colspan=2>
			  	Mon Oct 12 23:51:20 GMT 2026
			  </td>
			</tr>
			<tr>
			  <td width='150'>Time Zone:</td>
			  <td colspan=2>
			  <select name='tmzone' size="1">
				  <option value="0">International Date Line West (GMT-12:00)</option><option value="1">Midway Island, Samoa (GMT-12:00)</option><option value="2">Hawaii (GMT-10:00)</option><option value="3">Alaska (GMT-09:00)</option><option value="4">Pacific Time, Tijuana (GMT-08:00)</option><option value="5">Mountain Time (GMT-07:00)</option><option value="6">Chihuahua, La Paz, Mazatlan (GMT-07:00)</option><option value="7">Arizona (GMT-07:00)</option><option value="8">Central Time (GMT-06:00)</option><option value="9">Saskatchewan (GMT-06:00)</option><option value="10">Guadalajara, Mexico City, Monterrey (GMT-06:00)</option><option value="11">Central America (GMT-06:00)</option><option value="12">Eastern Time (GMT-05:00)</option><option value="13">Indiana (GMT-05:00)</option><option value="14">Bogota, Lima, Quito (GMT-05:00)</option><option value="15">Atlantic Time (GMT-04:00)</option><option value="16">Caracas, La Paz (GMT-04:00)</option><option value="17">Santiago (GMT+04:00)</option><option value="18">Newfoundland and Labrador (GMT-03:30)</option><option value="19">Brasilia (GMT-03:00)</option><option value="20">Buenos Aires, Georgetown (GMT-03:00)</option><option value="21">Greenland (GMT-03:00)</option><option value="22">Mid-Atlantic (GMT-02:00)</option><option value="23">Azores (GMT-01:00)</option><option value="24">Cape Verde Islands (GMT-01:00)</option><option value="25">Greenwich Mean Time: Dublin, Edinburgh, Lisbon, London (GMT+00:00)</option><option value="26">Casablanca, Monrovia (GMT+00:00)</option><option value="27">Belgrade, Bratislava, Budapest, Ljubljana, Prague (GMT+01:00)</option><option value="28">Sarajevo, Skopje, Warsaw, Zagreb (GMT+01:00)</option><option value="29">Brussels, Copenhagen, Madrid, Paris (GMT+01:00)</option><option value="30">Amsterdam, Berlin, Bern, Rome, Stockholm, Vienna (GMT+01:00)</option><option value="31">West Central Africa (GMT+01:00)</option><option value="32">Bucharest (GMT+02:00)</option><option value="33">Cairo (GMT+02:00)</option><option value="34">Helsinki, Kiev, Riga, Sofia, Tallinn, Vilnius (GMT+02:00)</option><option value="35">Athens, Istanbul, Minsk (GMT+02:00)</option><option value="36">Jerusalem (GMT+02:00)</option><option value="37">Harare, Pretoria (GMT+02:00)</option><option value="38">Moscow, St. Petersburg, Volgograd (GMT+03:00)</option><option value="39">Kuwait, Riyadh (GMT+03:00)</option><option value="40">Nairobi (GMT+03:00)</option><option value="41">Baghdad (GMT+03:00)</option><option value="42">Tehran (GMT+03:30)</option><option value="43">Abu Dhabi, Muscat (GMT+04:00)</option><option value="44">Baku, Tbilisi, Yerevan (GMT+04:00)</option><option value="45">Kabul (GMT+04:30)</option><option value="46">Ekaterinburg (GMT+05:00)</option><option value="47">Islamabad, Karachi, Tashkent (GMT+05:00)</option><option value="48" selected>Chennai, Kolkata, Mumbai, New Delhi (GMT+05:30)</option><option value="49">Kathmandu (GMT+05:45)</option><option value="50">Astana, Dhaka (GMT+06:00)</option><option value="51">Sri Jayawardenepura (GMT+06:00)</option><option value="52">Almaty, Novosibirsk (GMT+06:00)</option><option value="53">Yangon Rangoon (GMT+06:30)</option><option value="54">Bangkok, Hanoi, Jakarta (GMT+07:00)</option><option value="55">Krasnoyarsk (GMT+07:00)</option><option value="56">Beijing, Chongqing, Hong Kong, Urumqi (GMT+08:00)</option><option value="57">Kuala Lumpur, Singapore (GMT+08:00)</option><option value="58">Taipei (GMT+08:00)</option><option value="59">Perth (GMT+08:00)</option><option value="60">Irkutsk, Ulaanbaatar (GMT+08:00)</option><option value="61">Seoul (GMT+09:00)</option><option value="62">Osaka, Sapporo, Tokyo (GMT+09:00)</option><option value="63">Yakutsk (GMT+09:00)</option><option value="64">Darwin (GMT+09:30)</option><option value="65">Adelaide (GMT+09:30)</option><option value="66">Canberra, Melbourne, Sydney (GMT+10:00)</option><option value="67">Brisbane (GMT+10:00)</option><option value="68">Hobart (GMT+10:00)</option><option value="69">Vladivostok (GMT+10:00)</option><option value="70">Guam, Port Moresby (GMT+10:00)</option><option value="71">Magadan, Solomon Islands, New Caledonia (GMT+11:00)</option><option value="72">Fiji Islands, Kamchatka, Marshall Islands (GMT+12:00)</option><option value="73">Auckland, Wellington (GMT+12:00)</option>
			  </select>
			  </td>
			</tr>
		</table>
		<br>
		<input type='checkbox' name='dstEnabled'>
		Enable Day Save Time.<br><br>
		<input type='checkbox' name='ntpEnabled' onClick='ntpEnblChange()'>
		Sync to NTP Server.<br><br>
		<div id='ntpConfig'>
		  <table border="0" cellpadding="0" cellspacing="0">
			<tr>
			  <td width='150'>NTP Primary Time Server:</td>
			  <td>
			  <select id='ntpServerHost1' name='ntpServerHost1' size="1" onChange='ntpChange(ntpServerHost1, ntpServerOther1)'>
			  </select>
			  </td>
			  <td><input type='text' name='ntpServerOther1' disabled></td>
			</tr>
			<tr>
			  <td>NTP Secondary Time Server:</td>
			  <td>
			  <select id='ntpServerHost2' name='ntpServerHost2' size="1" onChange='ntpChange(ntpServerHost2, ntpServerOther2)'>
			  </select>
			  </td>
			  <td><input type='text' name='ntpServerOther2' disabled></td>
			</tr>
		  </table>
		  <br>
		  <table border="0" cellpadding="0" cellspacing="0">
			<tr>
			  <td width='150'>Sync Channel:</td>
			  <td colspan=2>
			  <select name='if_type' onClick='if_typeChange()'>
				<option value = "0" selected>INTERNET</option>
				<option value = "1">VOICE</option>
				<option value = "2">TR069</option>
				<option value = "3">Other</option>
			  </select>
			  </td>
			</tr>
			<tr>
			  <td width='150'>Select WAN:</td>
			  <td colspan=2>
			  <select name="if_wan">
			  <option value=65536>1_TR069_INTERNET_R_VID_140</option>

			  </select>
			  </td>
			</tr>
			<tr>
			  <td width='150'>Sync interval:</td>
			  <td colspan=2><input type='text' name='interval'> s</td>
			</tr>
		  </table>
		  <br><br>
		</div>
		<input type='submit' class="button" value="Save/Apply" onClick='on_submit();'>
		<input type='hidden' name="server1" value="">
		<input type='hidden' name="server2" value="">
		<input type="hidden" name="submit-url" value="/net_sntp_en.asp">
	  <input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
	  <script language="javascript">
		  with (document.forms[0]) {
			  dstEnabled.checked = true;
ntpEnabled.checked = true;
server1.value = "clock.fmt.he.net";
server2.value = "clock.nyc.he.net";
if_type.selectedIndex = 2;
if_typeChange();
if_wan.value = 65536;
interval.value = 86400;

			  writeNtpList(ntpServerHost1, ntpServerOther1, server1, true);
			  writeNtpList(ntpServerHost2, ntpServerOther2, server2, false);
			  ntpEnblChange();
		  }
	  </script>
	  </div>
	</blockquote>
</body>

</html>
