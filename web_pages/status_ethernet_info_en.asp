<!-- add by liuxiao 2008-01-21 -->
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

var ethers = new Array();
var clts = new Array();
ethers.push(new it_nr("0", new it("ifname", "PORT_1"), new it("rx_packets", 4828789), new it("rx_bytes", 400642083), new it("rx_errors", 0), new it("rx_dropped", 0), new it("tx_packets", 16265729), new it("tx_bytes", 21202943868), new it("tx_errors", 0), new it("tx_dropped", 0)));
ethers.push(new it_nr("1", new it("ifname", "PORT_2"), new it("rx_packets", 67521558), new it("rx_bytes", 16304777589), new it("rx_errors", 0), new it("rx_dropped", 115), new it("tx_packets", 220180498), new it("tx_bytes", 274857492566), new it("tx_errors", 0), new it("tx_dropped", 0)));

clts.push(new it_nr("0", new it("devname", "iot-device-01"), new it("macAddr", "02:00:00:00:00:03"), new it("ipAddr", "192.168.1.3"), new it("liveTime", "55173"), new it("connType", "wired")));
clts.push(new it_nr("1", new it("devname", "iot-device-02"), new it("macAddr", "02:00:00:00:00:04"), new it("ipAddr", "192.168.1.4"), new it("liveTime", "55181"), new it("connType", "wired")));
clts.push(new it_nr("2", new it("devname", "desktop-01"), new it("macAddr", "02:00:00:00:00:07"), new it("ipAddr", "192.168.1.7"), new it("liveTime", "84653"), new it("connType", "wired")));
clts.push(new it_nr("3", new it("devname", "tablet-01"), new it("macAddr", "02:00:00:00:00:05"), new it("ipAddr", "192.168.1.5"), new it("liveTime", "74966"), new it("connType", "wired")));
clts.push(new it_nr("4", new it("devname", "phone-01"), new it("macAddr", "02:00:00:00:00:09"), new it("ipAddr", "192.168.1.9"), new it("liveTime", "20433"), new it("connType", "wired")));
clts.push(new it_nr("5", new it("devname", "phone-02"), new it("macAddr", "02:00:00:00:00:22"), new it("ipAddr", "192.168.1.22"), new it("liveTime", "77392"), new it("connType", "wired")));


/********************************************************************
**          on document load
********************************************************************/
function on_init()
{
	if (lsteth.rows) {
		while (lsteth.rows.length > 2)
			lsteth.deleteRow(2);
	}

	for (var i = 0; i < ethers.length; i++) {
		var row = lsteth.insertRow(i + 2);

		row.nowrap = true;
		row.style.verticalAlign = "top";
		row.style.textAlign = "center";

		var cell = row.insertCell(0);
		cell.innerHTML = ethers[i].ifname;
		cell = row.insertCell(1);
		cell.innerHTML = ethers[i].rx_packets;
		cell = row.insertCell(2);
		cell.innerHTML = ethers[i].rx_bytes;
		cell = row.insertCell(3);
		cell.innerHTML = ethers[i].rx_errors;
		cell = row.insertCell(4);
		cell.innerHTML = ethers[i].rx_dropped;
		cell = row.insertCell(5);
		cell.innerHTML = ethers[i].tx_packets;
		cell = row.insertCell(6);
		cell.innerHTML = ethers[i].tx_bytes;
		cell = row.insertCell(7);
		cell.innerHTML = ethers[i].tx_errors;
		cell = row.insertCell(8);
		cell.innerHTML = ethers[i].tx_dropped;
	}

	if (lstdev.rows) {
		while (lstdev.rows.length > 1)
			lstdev.deleteRow(1);
	}

	for (var i = 0; i < clts.length; i++) {
		var row = lstdev.insertRow(i + 1);

		row.nowrap = true;
		row.style.verticalAlign = "top";
		row.style.textAlign = "center";

		var cell = row.insertCell(0);
		cell.innerHTML = clts[i].devname;
		cell = row.insertCell(1);
		cell.innerHTML = clts[i].macAddr;
		cell = row.insertCell(2);
		cell.innerHTML = clts[i].ipAddr;
		cell = row.insertCell(3);
		cell.innerHTML = clts[i].liveTime;
		cell = row.insertCell(4);
		cell.innerHTML = clts[i].connType;
	}
}
</SCRIPT>
</head>

<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" onLoad="on_init();">
	<blockquote>
		<div align="left" style="padding-left:20px;"><br>
			<div align="left"><b>Gateway Info:</b></div>
			<table class="flat" border="1" cellpadding="1" cellspacing="1">
				<tr>
					<td class="hdb" width="20%">IP Address</td>
					<td>192.168.1.1</td>
				</tr>
				<tr>
					<td class="hdb">MAC Address</td>
					<td>8c13e2431fc8</td>
				</tr>
			</table>
		</div>
		<br><br>
		<div align="left" style="padding-left:20px;">
			<div align="left"><b>Receive/Send Info：</b></div>
			<table id="lsteth" class="flat" border="1" cellpadding="1" cellspacing="1">
				<tr class="hdb" align="center" nowrap>
					<td>Interface</td>
					<td colspan="4">Receive</td>
					<td colspan="4">Send</td>
				</tr>
				<tr class="hdb" align="center" nowrap>
					<td>&nbsp;</td>
					<td>Packets</td>
					<td>Bytes</td>
					<td>Errors</td>
					<td>Dropped</td>
					<td>Packets</td>
					<td>Bytes</td>
					<td>Errors</td>
					<td>Dropped</td>
				</tr>
			</table>
		</div>
		<br><br>
		<div align="left" style="padding-left:20px;">
			<div align="left"><b>LAN Device Info：</b></div>
			<table id="lstdev" class="flat" border="1" cellpadding="1" cellspacing="1">
				<tr class="hdb" align="center" nowrap>
					<td>Host Name</td>
					<td>MAC Address</td>
					<td>IP Address</td>
					<td>Lease Time Left</td>
					<td>Connect Type</td>
				</tr>
			</table>
		</div>
	</blockquote>
</body>
<!-- add end by liuxiao 2008-01-21 -->

</html>
