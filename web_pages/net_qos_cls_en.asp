<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<HTML>
<HEAD>
<TITLE>QoS Settings</TITLE>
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

var dscps = new it_nr("dscplst", 
 new it(0, ""),
 new it(1, "Default(000000)"), 
 new it(57,  "AF13(001110)"), 
 new it(49,  "AF12(001100)"), 
 new it(41,  "AF11(001010)"),
 new it(33,  "CS1(001000)"),
 new it(89,  "AF23(010110)"),
 new it(81,  "AF22(010100)"),
 new it(73,  "AF21(010010)"),
 new it(65,  "CS2(010000)"),
 new it(121, "AF33(011110)"),
 new it(113, "AF32(011100)"),
 new it(105, "AF31(011010)"),
 new it(97,  "CS3(011000)"),
 new it(153, "AF43(100110)"),
 new it(145, "AF42(100100)"),
 new it(137, "AF41(100010)"),
 new it(129, "CS4(100000)"),
 new it(185, "EF(101110)"),
 new it(161, "CS5(101000)"),
 new it(193, "CS6(110000)"),
 new it(225, "CS7(111000)")
);

var iffs = new Array("", "LAN1", "LAN2");
var protos = new Array("", "TCP", "UDP", "ICMP", "TCP/UDP", "RTP");
//var protos = new Array("", "TCP", "UDP", "ICMP"); //Remove TCP/UDP, since e8 not require this, and in RG, this need to acl rules.
												  //So if user need this, just use web to add two QoS rules.
var rules = new Array();
rules.push(
new it_nr("rule_1",    
new it("index",0),
new it("state",0),
new it("prio", "1"),
new it("outif", "65535|0"),
new it("wanifname",  "Any"),
new it("IpProtocolType",1),
new it("sip6",  "::"),
new it("dip6",  "::"),
new it("sip6PrefixLen",0),
new it("dip6PrefixLen",0),
new it("mvid",0),
new it("mdscp",0),
new it("m1p",  0),
new it("vlan1p",0),
new it("ethType","0x0000"),
new it("phypt", 0),
new it("proto",0),
new it("dscp", 0),
new it("sip",  "0.0.0.0"),
new it("smsk", ""),
new it("dip",  "0.0.0.0"),
new it("dmsk", ""),
new it("spts", 0),
new it("spte", 0),
new it("dpts", 0),
new it("dpte", 0),
new it("dhcpopt_type_select", "0"),
new it("opt60_vendorclass", "(null)"),
new it("opt61_iaid", "0"),
new it("dhcpopt61_DUID_select", "0"),
new it("duid_hw_type", "0"),
new it("duid_mac", ""),
new it("duid_time", "0"),
new it("duid_ent_num", "0"),
new it("duid_ent_id", ""),
new it("opt125_ent_num", "0"),
new it("opt125_manufacturer", ""),
new it("opt125_product_class", ""),
new it("opt125_model", ""),
new it("opt125_serial", ""),
new it("smac", "00:00:00:00:00:00"), 
new it("smacw","00:00:00:00:00:00"), 
new it("dmac", "00:00:00:00:00:00"), 
new it("dmacw","00:00:00:00:00:00")));
rules.push(
new it_nr("rule_2",    
new it("index",1),
new it("state",0),
new it("prio", "1"),
new it("outif", "65535|0"),
new it("wanifname",  "Any"),
new it("IpProtocolType",1),
new it("sip6",  "::"),
new it("dip6",  "::"),
new it("sip6PrefixLen",0),
new it("dip6PrefixLen",0),
new it("mvid",0),
new it("mdscp",0),
new it("m1p",  0),
new it("vlan1p",0),
new it("ethType","0x0000"),
new it("phypt", 0),
new it("proto",0),
new it("dscp", 0),
new it("sip",  "0.0.0.0"),
new it("smsk", ""),
new it("dip",  "0.0.0.0"),
new it("dmsk", ""),
new it("spts", 0),
new it("spte", 0),
new it("dpts", 0),
new it("dpte", 0),
new it("dhcpopt_type_select", "0"),
new it("opt60_vendorclass", "(null)"),
new it("opt61_iaid", "0"),
new it("dhcpopt61_DUID_select", "0"),
new it("duid_hw_type", "0"),
new it("duid_mac", ""),
new it("duid_time", "0"),
new it("duid_ent_num", "0"),
new it("duid_ent_id", ""),
new it("opt125_ent_num", "0"),
new it("opt125_manufacturer", ""),
new it("opt125_product_class", ""),
new it("opt125_model", ""),
new it("opt125_serial", ""),
new it("smac", "00:00:00:00:00:00"), 
new it("smacw","00:00:00:00:00:00"), 
new it("dmac", "00:00:00:00:00:00"), 
new it("dmacw","00:00:00:00:00:00")));
rules.push(
new it_nr("rule_3",    
new it("index",2),
new it("state",0),
new it("prio", "1"),
new it("outif", "65535|0"),
new it("wanifname",  "Any"),
new it("IpProtocolType",1),
new it("sip6",  "::"),
new it("dip6",  "::"),
new it("sip6PrefixLen",0),
new it("dip6PrefixLen",0),
new it("mvid",0),
new it("mdscp",0),
new it("m1p",  0),
new it("vlan1p",0),
new it("ethType","0x0000"),
new it("phypt", 0),
new it("proto",0),
new it("dscp", 0),
new it("sip",  "0.0.0.0"),
new it("smsk", ""),
new it("dip",  "0.0.0.0"),
new it("dmsk", ""),
new it("spts", 0),
new it("spte", 0),
new it("dpts", 0),
new it("dpte", 0),
new it("dhcpopt_type_select", "0"),
new it("opt60_vendorclass", "(null)"),
new it("opt61_iaid", "0"),
new it("dhcpopt61_DUID_select", "0"),
new it("duid_hw_type", "0"),
new it("duid_mac", ""),
new it("duid_time", "0"),
new it("duid_ent_num", "0"),
new it("duid_ent_id", ""),
new it("opt125_ent_num", "0"),
new it("opt125_manufacturer", ""),
new it("opt125_product_class", ""),
new it("opt125_model", ""),
new it("opt125_serial", ""),
new it("smac", "00:00:00:00:00:00"), 
new it("smacw","00:00:00:00:00:00"), 
new it("dmac", "00:00:00:00:00:00"), 
new it("dmacw","00:00:00:00:00:00")));
rules.push(
new it_nr("rule_4",    
new it("index",3),
new it("state",0),
new it("prio", "1"),
new it("outif", "65535|0"),
new it("wanifname",  "Any"),
new it("IpProtocolType",1),
new it("sip6",  "::"),
new it("dip6",  "::"),
new it("sip6PrefixLen",0),
new it("dip6PrefixLen",0),
new it("mvid",0),
new it("mdscp",0),
new it("m1p",  0),
new it("vlan1p",0),
new it("ethType","0x0000"),
new it("phypt", 0),
new it("proto",0),
new it("dscp", 0),
new it("sip",  "0.0.0.0"),
new it("smsk", ""),
new it("dip",  "0.0.0.0"),
new it("dmsk", ""),
new it("spts", 0),
new it("spte", 0),
new it("dpts", 0),
new it("dpte", 0),
new it("dhcpopt_type_select", "0"),
new it("opt60_vendorclass", "(null)"),
new it("opt61_iaid", "0"),
new it("dhcpopt61_DUID_select", "0"),
new it("duid_hw_type", "0"),
new it("duid_mac", ""),
new it("duid_time", "0"),
new it("duid_ent_num", "0"),
new it("duid_ent_id", ""),
new it("opt125_ent_num", "0"),
new it("opt125_manufacturer", ""),
new it("opt125_product_class", ""),
new it("opt125_model", ""),
new it("opt125_serial", ""),
new it("smac", "00:00:00:00:00:00"), 
new it("smacw","00:00:00:00:00:00"), 
new it("dmac", "00:00:00:00:00:00"), 
new it("dmacw","00:00:00:00:00:00")));


/*
function on_chkstate(index)
{
	if(index < 0 || index >= rules.length)
		return; 
	rules[index].state = !rules[index].state;
//	rules[index].dirty = true;
}
*/

function on_chkclick(index)
{
	if(index < 0 || index >= rules.length)
		return; 
	rules[index].select = !rules[index].select;
}

function on_onedit(index)
{
	if(index < 0 || index >= rules.length)
		return;
	window.location.href = "net_qos_cls_edit_en.asp?rule=" + rules[index].enc();
}

/********************************************************************
**          on document load
********************************************************************/
function on_init()
{
	if(lstrc.rows){while(lstrc.rows.length > 2) lstrc.deleteRow(2);}
	for(var i = 0; i < rules.length; i++)
	{

		//var bcheck = " ";
		var row = lstrc.insertRow(i + 2);
		var strprio = "";
		row.nowrap = true;
		row.vAlign = "center";
		row.align = "left";

		var cell = row.insertCell(0);
		cell.innerHTML = rules[i].index;
		cell = row.insertCell(1);
		cell.innerHTML = rules[i].name;
		cell = row.insertCell(2);
		if (rules[i].mdscp != "0") {
			// Modified by Peichao.Li on 2018-07-11. For BUG#0003262.
			//cell.innerHTML = rules[i].mdscp-1;
			cell.innerHTML = (rules[i].mdscp-1)/4;
			// End of BUG#0003262.
		} else
			cell.innerHTML = "";
		cell = row.insertCell(3);
		//strprio = rules[i].prio.split("|");
        //cell.innerHTML = strprio[1];
		cell.innerHTML = rules[i].prio;
		cell = row.insertCell(4);
		if (rules[i].m1p != "0") {
			cell.innerHTML = rules[i].m1p-1;
		} else
			cell.innerHTML = "";
		cell = row.insertCell(5);
		cell.innerHTML = rules[i].ethType;
		cell = row.insertCell(6);
		cell.innerHTML = iffs[rules[i].phypt];
		cell = row.insertCell(7);
		cell.innerHTML = protos[rules[i].proto];
		cell = row.insertCell(8);
		//cell.innerHTML = dscps[rules[i].dscp];
		if (rules[i].dscp != "0") {
			// Modified by Peichao.Li on 2018-07-11. For BUG#0003262.
			//cell.innerHTML = rules[i].dscp-1;
			cell.innerHTML = (rules[i].dscp-1)/4;
			// End of BUG#0003262.
		} else 
			cell.innerHTML = "";
			
		cell = row.insertCell(9);
		// For IPv4 and IPv6 
		if ( 1 ) {		
			// For IPv4
			if ( rules[i].IpProtocolType == "1 ") {
				if (rules[i].sip == "0.0.0.0")
					cell.innerHTML = "";
				else {
					if(rules[i].smsk == "")
						cell.innerHTML = rules[i].sip;
					else
						cell.innerHTML = rules[i].sip + "/" + rules[i].smsk;
				}
			}
			// For IPv6
			else if ( rules[i].IpProtocolType == "2" ) {
				if (rules[i].sip6 == "::")
					cell.innerHTML = "";
				else {	
					if(rules[i].sip6PrefixLen == "")
						cell.innerHTML = rules[i].sip6;
					else
						cell.innerHTML = rules[i].sip6 + "/" + rules[i].sip6PrefixLen;					
				}
			}
		}
		// For IPv4 only
		else {
			if (rules[i].sip == "0.0.0.0")
				cell.innerHTML = "";
			else {
				if(rules[i].smsk == "")
					cell.innerHTML = rules[i].sip;
				else
					cell.innerHTML = rules[i].sip + "/" + rules[i].smsk;
			}
		}
		
		cell = row.insertCell(10);
		if (rules[i].spts == "0")
			cell.innerHTML = "";
		else if (rules[i].spte == "0")
			cell.innerHTML = rules[i].spts;
		else
			cell.innerHTML = ((typeof rules[i].spte == "undefined") ? rules[i].spts : rules[i].spts + ":" + rules[i].spte);
		
		cell = row.insertCell(11);
		// For IPv4 and IPv6 
		if ( 1 ) {		
			// For IPv4
			if ( rules[i].IpProtocolType == "1" ) {
				if (rules[i].dip == "0.0.0.0")
					cell.innerHTML = "";
				else {
					if(rules[i].dmsk == "")
						cell.innerHTML = rules[i].dip;
					else
						cell.innerHTML = rules[i].dip + "/" + rules[i].dmsk;
				}
			}
			// For IPv6
			else if ( rules[i].IpProtocolType == "2" ) {
				if (rules[i].dip6 == "::")
					cell.innerHTML = "";
				else {					
					if(rules[i].dip6PrefixLen == "")
						cell.innerHTML = rules[i].dip6;
					else
						cell.innerHTML = rules[i].dip6 + "/" + rules[i].dip6PrefixLen;
				}
			} 
		}
		// For IPv4 only
		else {
			if (rules[i].dip == "0.0.0.0")
				cell.innerHTML = "";
			else {
				if(rules[i].dmsk == "")
					cell.innerHTML = rules[i].dip;
				else
					cell.innerHTML = rules[i].dip + "/" + rules[i].dmsk;
			}
		}
		
		cell = row.insertCell(12);
		if (rules[i].dpts == "0")
			cell.innerHTML = "";
		else if (rules[i].dpte == "0")
			cell.innerHTML = rules[i].dpts;
		else
			cell.innerHTML = rules[i].dpts + ":" + rules[i].dpte;
		cell = row.insertCell(13);
		cell.innerHTML = ((rules[i].smac=="00:00:00:00:00:00")?"":rules[i].smac);
		cell = row.insertCell(14);
		cell.innerHTML = ((rules[i].dmac=="00:00:00:00:00:00")?"":rules[i].dmac);
		cell = row.insertCell(15);
		if (rules[i].vlan1p != "0") {
			cell.innerHTML = rules[i].vlan1p-1;
		} else
			cell.innerHTML = "";
		/*
		cell = row.insertCell(15);
		cell.align = "center";
		if(rules[i].state)
			bcheck = "checked";
		cell.innerHTML = "<input type=\"checkbox\" onClick=\"on_chkstate(" + i + ");\" "+bcheck+">";
		*/
		cell = row.insertCell(16);
		cell.align = "center";
		cell.innerHTML = "<input type=\"checkbox\" onClick=\"on_chkclick(" + i + ");\">";
		cell = row.insertCell(17);
		cell.align = "center";
		cell.innerHTML = "<input type=\"button\" onClick=\"on_onedit(" + i + ");\" value=\"Edit\">";
		
		cell = row.insertCell(18);
		if ( 1 ) {			
			if (rules[i].IpProtocolType == "1")
				cell.innerHTML = "IPv4";
			else if (rules[i].IpProtocolType == "2")
				cell.innerHTML = "IPv6";
		}
		else {				
			cell.innerHTML = "IPv4";		
		}
	}
}

function rc2string(it)
{
	return it.index + "," + Number(it.state) + "," + Number(it.select);// + "|" + it.tporte + "|" + it.oprotocol + "|" + it.oportb + "|" + it.oporte; 
}

/********************************************************************
**          on document submit
********************************************************************/
function on_submit() 
{
	var tmplst = "";
	var first = true;

	if (rules.length == 0)
		return;
	
	with ( document.forms[0] ) 
	{
		for(var i = 0; i < rules.length; i++)
		{
			if(first)
			{
				first = false;
			}
			else 
			{
				tmplst += "&";
			}
			tmplst += rc2string(rules[i]);
		}
		lst.value = tmplst;
		submit();
	}
}

</SCRIPT>
</HEAD>

<!-------------------------------------------------------------------------------------->
<!--主页代码-->
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" onLoad="on_init();">
	<blockquote>
		<DIV align="left" style="padding-left:20px; padding-top:5px;">
			<form id="form" action="/boaform/admin/formQosRule" method="post">
				<b>QoS Settings</b>
				<br><br>
				<div class="tip" style="width:90% ">
					Add Or Delete QoS Configuration<font color="red">(Click "Save/Apply" to Take Effect)</font>
				</div>
				<br>
				<hr class="sep" size="1" width="100%">
				<br>
				<table class="flat" id="lstrc" border="1" cellpadding="0" cellspacing="1">
				   <tr class="hdb" align="center" nowrap bgcolor="#CCCCCC">
						<td colspan="2">&nbsp;</td>
						<td colspan="3">Mark</td>
						<td colspan="10">Stream Classify Rule</td>
						<td colspan="3">&nbsp;</td>
						<td colspan="3">&nbsp;</td>
					</tr>
				   <tr class="hdb" align="center" nowrap>
						<td>Serial No.</td>
						<td>Queue</td>
						<td>DSCP Mark</td>
						<td>IP Priority</td>
						<td>802.1P Mark</td>
						<td>EthType</td>
						<td>LAN Port</td>
						<td>Protocol</td>
						<td>DSCP</td>
						<td>Src IP Address/Subnet Mask</td>
						<td>Src port</td>
						<td>Dst IP Address/Subnet Mask</td>
						<td>Dst Port</td>
						<td>Src MAC Address</td>
						<td>Dst MAC Address</td>
						<td>802.1P</td>
						<!--<td>启用/禁用</td>-->
						<td>Delete</td>
						<td>Edit</td>
						<td>IP Protocol Ver.</td>
					</tr>
				</table>
				<br>
				<input type="button" class="button" onClick="location.href='net_qos_cls_edit_en.asp';" value="Add">
				<input type="button" class="button" onClick="on_submit();" value="Save/Apply">
				<input type="hidden" id="lst" name="lst" value="">
				<input type="hidden" name="submit-url" value="/net_qos_cls_en.asp">
			<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
		</DIV>
	</blockquote>
</body>

</html>
