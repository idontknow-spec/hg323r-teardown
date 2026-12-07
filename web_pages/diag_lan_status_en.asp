<html>
<! Copyright (c) Realtek Semiconductor Corp., 2003. All Rights Reserved. ->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=gbk">
<title>HG323R—LAN STATUS</title>
<script type="text/javascript" src="share.js">
</script>
<STYLE type=text/css>
@import url(/style/default.css);
</STYLE>
<SCRIPT language="javascript" src="common.js"></SCRIPT>

<SCRIPT>

var lan_ports_status = [1,1];
var lan_ports_names = ["LAN1","LAN2"];


function on_init()
{
	var lanNumbers = lan_ports_status.length;
	var table = document.getElementById("lan_stat");

	for(var i = 0 ; i < lanNumbers ; i++)
	{
		var cell;
		var row = table.insertRow(-1);

		cell = row.insertCell(0);
		//cell.innerHTML = "LAN" + (i+1);
		cell.innerHTML = lan_ports_names[i];
		cell = row.insertCell(1);
		switch(lan_ports_status[i])
		{
		case 0:
			cell.innerHTML = "PASS";
			break;
		case 1:
			cell.innerHTML = "FAIL";
			break;
		}
	}
}

</SCRIPT>
</head>

<body onLoad="on_init();" topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000">
<blockquote>
<DIV align="left" style="padding-left:20px; padding-top:5px">
<br>
<b>LAN Detect Status:</b>
<table id="lan_stat" class="flat" border="1" cellpadding="2" cellspacing="0">
	<tbody align="center">
		<tr align="center" class="hd">
			<td width=50>PORT</td>
			<td width=200>STATUS</td>
		</tr>
	</tbody>
</table>
  <br>
      <input type="hidden" value="/diag_lan_status_en.asp" name="submit-url">
</DIV>
</blockquote>
</body>

</html>
