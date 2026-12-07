<html>
<! Copyright (c) Realtek Semiconductor Corp., 2003. All Rights Reserved. ->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=gbk">
<title>HG323R-LOOPBACK DETECT</title>
<script type="text/javascript" src="share.js">
</script>
<STYLE type=text/css>
@import url(/style/default.css);
</STYLE>
<SCRIPT language="javascript" src="common.js"></SCRIPT>

<SCRIPT>

var lbd_enable=1;
var lbd_exist_period=5;
var lbd_cancel_period=300;
var lbd_ether_type = 0xFFFA;
var lbd_vlans = "0";
var lbd_port_status = [0,0];
var lan_ports_names = ["LAN1","LAN2"];


function on_init()
{
	if(lbd_enable)
		document.lbd.enable.checked = true;

	document.lbd.exist_period.value = lbd_exist_period;
	document.lbd.cancel_period.value = lbd_cancel_period;
	document.lbd.ether_type.value = lbd_ether_type.toString(16).toUpperCase();
	document.lbd.vlans.value = lbd_vlans;

	var table = document.getElementById("port_status");

	for(var i = 0 ; i < lbd_port_status.length ; i++)
	{
		var cell;
		var row = table.insertRow(-1);

		cell = row.insertCell(0);
		//cell.innerHTML = "LAN" + (i+1);
		cell.innerHTML = lan_ports_names[i];

		cell = row.insertCell(1);
		switch(lbd_port_status[i])
		{
		case 0:
			cell.innerHTML = "No Loopback";
			break;
		case 1:
			cell.innerHTML = "Loopback Detected and Port Closed";
			break;
		case 2:
			cell.innerHTML = "Loopback Detected but Port not Closed";
			break;
		}
	}

	update_gui();
}

function disable_by_class(str_class, disable)
{
	var elements = document.getElementsByClassName(str_class);

	for (var i = 0 ; i < elements.length ; i++)
		elements[i].disabled = disable;
}

function update_gui()
{
	with(document.lbd)
	{
		if(enable.checked == true)
			disable_by_class("lbd", false);
		else
			disable_by_class("lbd", true);
	}
}

function on_submit()
{
	with(document.lbd)
	{
		if(enable.checked == false)
			return true;

		if(!sji_checkdigitrange(exist_period.value, 1, 60))
		{
			alert("Loopbakc frame interval 1~60S！");
			exist_period.focus();
			return false;
		}

		if(!sji_checkdigitrange(cancel_period.value, 60, 1800))
		{
			alert("Recover frame interval 60~1800！");
			cancel_period.focus();
			return false;
		}

		if(!sji_checkhex(ether_type.value, 1, 4))
		{
			alert("EtherType should be hexadecimal");
			ether_type.focus();
			return false;
		}

		if(vlans.value.length <= 0)
		{
			alert("must specify VLAN ID！");
			vlans.focus();
			return false;
		}
	}
	return true;
}
</SCRIPT>
</head>

<body onLoad="on_init();" topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000">
<blockquote>
<DIV align="left" style="padding-left:20px; padding-top:5px">

<form action=/boaform/formLBD method=POST name="lbd">
<div class="tip" style="width:90% ">
	<b>Diagnose -- Loopback Test</b><br><br>	
</div>
<table border=0 width="600" cellspacing=4 cellpadding=0>
  <tr><hr size=1 noshade align=top></tr>
  <tr>
      <td width="30%">Enable Loopback Detection:</td>
      <td width="70%"><input type="checkbox" name="enable" value="1" onClick="update_gui();"></td>
  </tr>
  <tr>
      <td width="30%">Detection Frame Interval:</td>
      <td width="70%"><input type="text" class="lbd" name="exist_period" size="15" maxlength="5"> (1~60)s</td>
  </tr>
  <tr>
      <td width="30%">Recover Frame Interval:</td>
      <td width="70%"><input type="text" class="lbd" name="cancel_period" size="15" maxlength="15"> (60 ~ 1800)s</td>
  </tr>
  <tr>
      <td width="30%">EtherType:</td>
      <td width="70%">0x<input type="text" class="lbd" name="ether_type" size="13" maxlength="4"></td>
  </tr>
  <tr>
      <td width="30%">VLAN ID:</td>
      <td width="70%"><input type="text" class="lbd" name="vlans" size="30" maxlength="300"></td>
  </tr>
  <tr><td></td><td width="70%">Use "," to Separate，0 Means untagged(ex. 0,45,46)</td></tr>
</table>
  <input type="submit" value="Save/Apply" onClick="return on_submit()">
  </tr>
  <tr><hr size=1 noshade align=top></tr>
<br>
<b>Port Loopback Detect State:</b>
<table id="port_status" class="flat" border="1" cellpadding="2" cellspacing="0">
	<tbody align="center">
		<tr align="center" class="hd">
			<td width=50>Port</td>
			<td width=200>State</td>
		</tr>
	</tbody>
</table>
  <br>
      <input type="hidden" value="/diag_loopback_detect_en.asp" name="submit-url">
<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
</DIV>
</blockquote>
</body>

</html>
