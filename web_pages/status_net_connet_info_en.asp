<!-- add by liuxiao 2008-01-16 -->
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html>
<head>
<title>HG323R</title>
<meta http-equiv=pragma content=no-cache>
<meta http-equiv=cache-control content="no-cache, must-revalidate">
<meta http-equiv=content-type content="text/html; charset=gbk">
<meta http-equiv="refresh" content="5">
<meta http-equiv=content-script-type content=text/javascript>
<style type=text/css>
@import url(/style/default.css);
</style>
<script language="javascript" src="common.js"></script>
<SCRIPT language="javascript" type="text/javascript">
var links = new Array();
links.push(new it_nr("0", new it("servName", "1_TR069_INTERNET_R_VID_140"), new it("encaps", "VCMUX"), new it("servType", "UBR Without PCR"), new it("protocol", "PPPoE"), new it("ipAddr", "203.0.113.65"), new it("vlanId", 140), new it("igmpEnbl", 1), new it("qosEnbl", 0), new it("strStatus", "up"), new it("netmask", "255.255.255.255"), new it("dns1", "192.0.2.65"), new it("dns2", "192.0.2.1"), new it("gateway", "203.0.113.1"), new it("MacAddr", "AA:BB:CC:DD:EE:F1"), new it("WanService", "n/a")));

/********************************************************************
**          on document load
********************************************************************/
function on_init()
{
	if(lstrc.rows){while(lstrc.rows.length > 1) lstrc.deleteRow(1);}
	for(var i = 0; i < links.length; i++)
	{
		var row = lstrc.insertRow(i + 1);

		row.nowrap = true;
		row.vAlign = "top";
		row.align = "center";

		var cell = row.insertCell(0);
		cell.innerHTML = links[i].servName;
		cell = row.insertCell(1);
		cell.innerHTML = links[i].vlanId;
		cell = row.insertCell(2);
//		cell.innerHTML = links[i].servType;
//		cell = row.insertCell(3);
//		cell.innerHTML = links[i].encaps;
//		cell = row.insertCell(4);
		cell.innerHTML = links[i].protocol;
		cell = row.insertCell(3);
		cell.innerHTML = links[i].igmpEnbl ? "Enable" : "Disable";
		cell = row.insertCell(4);
		cell.innerHTML = links[i].strStatus;
		cell = row.insertCell(5);
		cell.innerHTML = links[i].ipAddr;
		cell = row.insertCell(6);
		cell.innerHTML = links[i].netmask;
		cell = row.insertCell(7);
		cell.innerHTML = links[i].MacAddr;
	}

	if(net_info.rows){while(net_info.rows.length > 1) net_info.deleteRow(1);}
	for(var i = 0; i < links.length; i++)
	{
		var row = net_info.insertRow(i + 1);

		row.nowrap = true;
		row.vAlign = "top";
		row.align = "center";

		var cell = row.insertCell(0);
		cell.innerHTML = links[i].servName;
		cell = row.insertCell(1);
		cell.innerHTML = links[i].gateway;
		cell = row.insertCell(2);
		cell.innerHTML = links[i].dns1;
		cell = row.insertCell(3);
		cell.innerHTML = links[i].dns2;
	}
}

</SCRIPT>

</head>
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" onLoad="on_init();">
	<blockquote>
		<div align="left" style="padding-left:20px;"><br>
			<div align="left"><b>WAN Info</b></div>
			<table class="flat" id="lstrc" border="1" cellpadding="1" cellspacing="1" width="90%">
				<tr class="hdb" align="center" nowrap>
					<td>Interface</td>
					<td>VLAN ID</td>
					<!-- td>服务类别</td>
					<td>封装方式</td -->
					<td>Protocol</td>
					<td>IGMP</td>
					<td>Status</td>
					<td>IP Address</td>
					<!-- Added by Jack.Tam on 2017-11-07. For BUG#0003075. -->
					<td>Netmask</td>
					<td>MAC Address</td>					
					<!-- End of BUG#0003075. -->
				</tr>
			</table>
			<br><br>
			<b>NetWork Info </b>
			<br>
			<table class="flat" id="net_info" border="1" cellpadding="1" cellspacing="1" width="90%">
				<tr class="hdb" align="center" nowrap>
					<td>Service Interface</td>
					<td>Default Gateway</td>
					<td>Primary DNS</td>
					<td>Secondary DNS</td>
				</tr>
			</table>
		</div>
	</blockquote>
</body>

</html>
