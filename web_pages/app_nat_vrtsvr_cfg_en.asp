<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<HTML>
<HEAD>
<TITLE>VIRTUAL SERVER SETTINGS</TITLE>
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

var protos = new Array( "TCP/UDP", "TCP", "UDP");
var rcs = new Array();
with(rcs){push(new it_nr("0", new it("serverIp", "192.168.1.236"), new it("svrName", "immich_edge"), new it("wanStartPort", 8443), new it("wanEndPort", 8443), new it("lanPort", 8443), new it("protoType", 1), new it("enable", 1), new it("remotehost", "0.0.0.0")));
push(new it_nr("1", new it("serverIp", "192.168.1.226"), new it("svrName", "rustdesk"), new it("wanStartPort", 21115), new it("wanEndPort", 21115), new it("lanPort", 21115), new it("protoType", 1), new it("enable", 1), new it("remotehost", "0.0.0.0")));
push(new it_nr("2", new it("serverIp", "192.168.1.226"), new it("svrName", "rustdesk"), new it("wanStartPort", 21116), new it("wanEndPort", 21116), new it("lanPort", 21116), new it("protoType", 1), new it("enable", 1), new it("remotehost", "0.0.0.0")));
push(new it_nr("3", new it("serverIp", "192.168.1.226"), new it("svrName", "rustdesk"), new it("wanStartPort", 21117), new it("wanEndPort", 21117), new it("lanPort", 21117), new it("protoType", 1), new it("enable", 1), new it("remotehost", "0.0.0.0")));
push(new it_nr("4", new it("serverIp", "192.168.1.226"), new it("svrName", "rustdesk"), new it("wanStartPort", 21116), new it("wanEndPort", 21116), new it("lanPort", 21116), new it("protoType", 2), new it("enable", 1), new it("remotehost", "0.0.0.0")));
}

function on_chkclick(index)
{
	if(index < 0 || index >= rcs.length)
		return; 
	rcs[index].select = !rcs[index].select;
}

/********************************************************************
**          on document load
********************************************************************/
function on_init()
{
	sji_docinit(document);
	
	if(lstrc.rows){while(lstrc.rows.length > 1) lstrc.deleteRow(1);}
	for(var i = 0; i < rcs.length; i++)
	{
		var row = lstrc.insertRow(i + 1);
		
		row.nowrap = true;
		row.vAlign = "top";
		row.align = "center";
		var cell = row.insertCell(0);
		cell.innerHTML = rcs[i].svrName;
		cell = row.insertCell(1);
		if(rcs[i].enable == "1")
			cell.innerHTML = "enable";
		else
			cell.innerHTML = "disable";
		cell = row.insertCell(2);
		if(rcs[i].remotehost[0] == '0')
			cell.innerHTML = "Any";
		else
			cell.innerHTML = rcs[i].remotehost;
		cell = row.insertCell(3);
		cell.innerHTML = rcs[i].wanStartPort;
		cell = row.insertCell(4);
		cell.innerHTML = rcs[i].wanEndPort;
		cell = row.insertCell(5);
		cell.innerHTML = protos[rcs[i].protoType];
		cell = row.insertCell(6);
		cell.innerHTML = rcs[i].serverIp;
		cell = row.insertCell(7);
		cell.innerHTML = rcs[i].lanPort;
		cell = row.insertCell(8);
		cell.align = "center";
		cell.innerHTML = "<input type=\"checkbox\" name=\"rml"
				+ i + "\" value=\"ON\" onClick=\"on_chkclick(" + i + ");\">";
	}
}

/********************************************************************
**          on document submit
********************************************************************/
function on_submit() 
{
	with ( document.forms[0] ) 
	{
		form.bcdata.value = sji_encode(rcs, "select");
		submit();
	}
}

</SCRIPT>
</HEAD>

<!-------------------------------------------------------------------------------------->
<!--主页代码-->
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" onLoad="on_init();">
	<blockquote>
		<DIV align="left" style="padding-left:20px; padding-top:5px">
			<form id="form" action="/boaform/admin/formVrtsrv" method="post">
				<b>NAT --Virtual Server Configuration</b>
				<div class="tip" style="width:90% ">
					<br><br>Virtual Server use LAN Device As a Server，Remote Get Access this Server from WAN side,32 Configurations at Most.<br><br>
				</div>
				<hr align="left" class="sep" size="1" width="90%">
				<br>				
				<table class="flat" id="lstrc" border="1" cellpadding="0" cellspacing="1">
				   <tr class="hdb" align="center" nowrap>
					  <td>Server Name</td>
					  <td width="90px">Status</td>
					  <td width="90px">External IP Addr</td>
					  <td width="90px">External Start Port</td>
					  <td width="90px">External End Port</td>
					  <td width="60px">Protocol</td>
					  <td width="120px">Server IP Address</td>
					  <td width="90px">SPORT</td>
					  <td width="40px">Delete</td>
				   </tr>
				</table>
				<br>
				<input type="button" class="button" onClick="location.href='app_nat_vrtsvr_add_en.asp';" value="Add">
				<input type="button" class="button" onClick="on_submit();" value="Delete">
				<input type="hidden" id="action" name="action" value="delete">
				<input type="hidden" name="bcdata" value="le">
				<input type="hidden" name="submit-url" value="">
			<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
		</DIV>
	</blockquote>
</body>

</html>
