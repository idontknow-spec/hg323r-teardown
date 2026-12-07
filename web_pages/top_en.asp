<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<HTML>
<HEAD>
<TITLE>ONT</TITLE>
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

/********************************************************************
var timeout = 300000;
var timeoutTimer;

timeoutTimer = setTimeout(timeoutFunc, timeout);

function timeoutFunc()
{
	document.forms[0].submit();
}

function resetTimeoutFunc()
{
	clearTimeout(timeoutTimer);
	timeoutTimer = setTimeout(timeoutFunc, timeout);
}
********************************************************************/

/********************************************************************
**          menu class
********************************************************************/
function menu(name)
{
	this.name = name;
	this.names = new Array();
	this.objs = new Array();
	
	this.destroy = function(){delete map;map = null;}
	this.add = function(obj, name){var i = this.names.length; if(name){this.names[i] = name;}else{this.names[i] = obj.name;} this.objs[i] = obj;}
	
	return this;
}

var mnroot = new menu("root");
var mncata = null;
var mnpage = null;
mncata = new menu("Status");mnpage = new menu(" Device Information ");mnpage.add("status_device_basic_info_en.asp","Device Basic Information");mncata.add(mnpage);mnpage = new menu(" WAN Connection Info ");mnpage.add("status_net_connet_info_en.asp","IPv4  Connection Information");mnpage.add("status_net_connet_info_ipv6_en.asp","IPv6 Connection Information");mnpage.add("status_epon_en.asp","EPON Information");mnpage.add("status_dhcp_uptime_en.asp","DHCP Uptime");mnpage.add("status_pppoe_uptime_en.asp","PPPOE Uptime");mncata.add(mnpage);mnpage = new menu(" User Information ");mnpage.add("status_wlan_info_11n_en.asp","WLAN Interface Information");mnpage.add("status_ethernet_info_en.asp","LAN Interface Information");mncata.add(mnpage);mnpage = new menu(" VOIP Information ");mnpage.add("status_voip_info_en.asp","VOIP Information");mncata.add(mnpage);mnpage = new menu(" Remote Management Status ");mnpage.add("status_tr069_info_admin_en.asp","TR069 Connection State");mnpage.add("status_tr069_config_admin_en.asp","TR069 Configuration State");mncata.add(mnpage);mnroot.add(mncata);mncata = new menu("Network");mnpage = new menu(" Internet ");mnpage.add("boaform/formWanRedirect?redirect-url=/net_eth_links_en.asp&if=eth","Internet Connection");mnpage.add("nat_conf_en.asp","NAT Configuration");mncata.add(mnpage);mnpage = new menu(" Binding ");mnpage.add("net_vlan_mapping_en.asp","Binding Mode");mncata.add(mnpage);mnpage = new menu(" LAN IP Address ");mnpage.add("net_dhcpd_en.asp","IPv4 Configuration");mnpage.add("ipv6_en.asp","IPv6 Configuration");mnpage.add("dhcpdv6_en.asp","IPv6 DHCP Server Configuration");mnpage.add("radvdconf_en.asp","RA Configuration");mncata.add(mnpage);mnpage = new menu("WLAN");mnpage.add("wlbasic_en.asp","WLAN Basic");mnpage.add("wlmultipleap_en.asp","WLAN Advanced");mnpage.add("wlwpa_en.asp","WLAN Security");mnpage.add("wlwps_en.asp","WPS Configuration");mncata.add(mnpage);mnpage = new menu(" Remote ");mnpage.add("net_tr069_stun_en.asp","ITMS Server");mnpage.add("net_certca_en.asp","Upload CA Certificate");mncata.add(mnpage);mnpage = new menu("LOID Configuration");mnpage.add("usereg_inside_menu_en.asp","LOID Configuration");mnpage.add("usereg_inside_menu2_en.asp","PonPwd Config");mncata.add(mnpage);mnpage = new menu(" QoS ");mnpage.add("net_qos_imq_policy_en.asp","Policy Configuration");mnpage.add("net_qos_cls_en.asp","QoS Classify");mnpage.add("net_qos_traffictl_en.asp","TC");mncata.add(mnpage);mnpage = new menu(" Time ");mnpage.add("net_sntp_en.asp","Timer Server");mncata.add(mnpage);mnpage = new menu(" Router ");mnpage.add("rip_en.asp","RIP");mnpage.add("routing_en.asp","Static Route");mncata.add(mnpage);mnroot.add(mncata);mncata = new menu("Security");mnpage = new menu(" WAN Access ");mnpage.add("secu_urlfilter_cfg_en.asp","WAN Access Configuration");mnpage.add("secu_cpu_rate_en.asp","CPU Rate");mncata.add(mnpage);mnpage = new menu(" FireWall ");mnpage.add("secu_firewall_level_en.asp","Security Level");mnpage.add("secu_firewall_dosprev_en.asp","Attack Protection Configuration");mncata.add(mnpage);mnpage = new menu(" MAC Filter ");mnpage.add("secu_macfilter_src_en.asp","MAC Filter");mncata.add(mnpage);mnpage = new menu(" Port Filter ");mnpage.add("rmtacc_en.asp","Common Port Filter");mnpage.add("secu_portfilter_cfg_en.asp","Port Filter");mncata.add(mnpage);mnroot.add(mncata);mncata = new menu("Application");mnpage = new menu(" Advanced NAT ");mnpage.add("algonoff_en.asp","ALG Configuration");mnpage.add("fw-dmz_en.asp","DMZ Configuration");mnpage.add("app_nat_vrtsvr_cfg_en.asp","NAT Configuration");mncata.add(mnpage);mnpage = new menu(" UPNP ");mnpage.add("app_upnp_en.asp","UPNP Configuration");mncata.add(mnpage);mnpage = new menu(" VOIP ");mnpage.add("app_voip_en.asp","VOIP Configuration");mnpage.add("app_voip2_en.asp","Advanced VOIP Configuration");mncata.add(mnpage);mnpage = new menu(" IGMP ");mnpage.add("app_igmp_snooping_en.asp","IGMP SNOOPING");mnpage.add("app_igmp_proxy_en.asp","IGMP Proxy ");mncata.add(mnpage);mnpage = new menu(" MLD ");mnpage.add("app_mld_snooping_en.asp","MLD SNOOPING Configuration");mnpage.add("app_mldProxy_en.asp","MLD Proxy Configuration");mncata.add(mnpage);mnpage = new menu(" Daily Application ");mnpage.add("app_iptv_en.asp","IPTV");mncata.add(mnpage);mnpage = new menu(" DDNS ");mnpage.add("app_ddns_show_en.asp","DDNS Configuration");mncata.add(mnpage);mnroot.add(mncata);mncata = new menu("Management");mnpage = new menu(" User Management ");mnpage.add("mgm_usr_user_en.asp","User Management");mncata.add(mnpage);mnpage = new menu(" Device Management ");mnpage.add("mgm_dev_reboot_en.asp","Reboot");mnpage.add("sys_schedule_en.asp","Timely Reboot");mnpage.add("mgm_dev_upgrade_en.asp","Upgrade");mnpage.add("mgm_dev_reset_en.asp","Restore Default");mnpage.add("mgm_config_file_en.asp","Config File Management");mncata.add(mnpage);mnpage = new menu(" Log File ");mnpage.add("mgm_log_cfg_en.asp","Level");mnpage.add("mgm_log_view_en.asp","Set Loglevel");mncata.add(mnpage);mnpage = new menu(" Maintain ");mnpage.add("mgm_mnt_mnt_en.asp","Maintain");mncata.add(mnpage);mnroot.add(mncata);mncata = new menu("Diagnose");mnpage = new menu(" Network Diagnose ");mnpage.add("diag_ping_admin_en.asp","PING Diagnose");mnpage.add("diag_tracert_admin_en.asp","Tracert Diagnose");mnpage.add("diagnose_tr069_admin_en.asp","Manually  Inform Use Tr069");mncata.add(mnpage);mnpage = new menu(" LoopBack Detect ");mnpage.add("diag_loopback_detect_en.asp","LoopBack Detect");mncata.add(mnpage);mnpage = new menu(" Port Status ");mnpage.add("diag_lan_status_en.asp","Port Status");mnpage.add("diag_port_mirror_en.asp","Port mirror");mncata.add(mnpage);mnroot.add(mncata);mncata = new menu("Help");mnpage = new menu(" State Help ");mnpage.add("/help/help_status_device_en.html","Device Info ");mnpage.add("/help/help_status_net_en.html","Wan Info ");mnpage.add("/help/help_status_user_en.html","User Info ");mnpage.add("/help/help_status_voip_en.html","VOIP Info ");mncata.add(mnpage);mnpage = new menu(" Network Help ");mnpage.add("/help/help_net_broadband_en.html","Wan Settings ");mnpage.add("/help/help_net_dhcp_en.html","DHCP Settings ");mnpage.add("/help/help_net_wlan_en.html","WLAN Settings ");mnpage.add("/help/help_net_remote_en.html","Remote Management ");mnpage.add("/help/help_net_qos_en.html","QoS ");mnpage.add("/help/help_net_time_en.html","Time Management ");mnpage.add("/help/help_net_route_en.html","Router Management ");mncata.add(mnpage);mnpage = new menu(" Security Help ");mnpage.add("/help/help_security_wanaccess_en.html","WAN Access ");mnpage.add("/help/help_security_firewall_en.html","Firewall ");mnpage.add("/help/help_security_macfilter_en.html","MAC Filter ");mnpage.add("/help/help_security_portfilter_en.html","Port Filter ");mncata.add(mnpage);mnpage = new menu(" Application Help ");mnpage.add("/help/help_apply_ddns_en.html","DDNS Management ");mnpage.add("/help/help_apply_nat_en.html","Advanced NAT Management ");mnpage.add("/help/help_apply_upnp_en.html","UPNP Management ");mnpage.add("/help/help_apply_voip_en.html","VOIP Management ");mnpage.add("/help/help_apply_igmp_en.html","IGMP Management");mncata.add(mnpage);mnpage = new menu(" Management Help ");mnpage.add("/help/help_manage_user_en.html","User Management ");mnpage.add("/help/help_manage_device_en.html","Device Management ");mnpage.add("/help/help_manage_logfile_en.html","Log File Management ");mnpage.add("/help/help_manage_keep_en.html","Mantain Management ");mncata.add(mnpage);mnroot.add(mncata);
var paskdiff = 0;


/********************************************************************
**          on document load
********************************************************************/
function on_init()
{
	if(paskdiff == 1)
	{
		window.top.location.href = "/admin/login_en.asp";
	}
	var fst = null;
	
	if(!topmenu) topmenu = document.getElementById("topmenu");
	if(!submenu) submenu = document.getElementById("submenu");
	
	if(topmenu.cells){while(topmenu.cells.length > 0) topmenu.deleteCell(0);}
	
	for(var i = 0; i < mnroot.names.length; i++)
	{
		var cell = topmenu.insertCell(i);
        var txt = "<p align=\"center\"><b><font size=\"2\">"; 
		txt += "<a href=\"#\" onClick=\"on_catolog(" + i + ");\">";
		txt += "<span style=\"font-size:9pt\">" + mnroot.names[i] + "</span></a></font></b>";
		cell.bgColor = "#808080";
		cell.width = "15%";
		cell.innerHTML = txt;
		cell.mnobj = mnroot.objs[i];
		if(fst == null)fst = i;
	}
	topmenu.sel = 0;
	topmenu.cells[0].bgColor = "#aca899";
	menuname.innerHTML = mnroot.names[0];
	on_catolog(fst);
}

/********************************************************************
**          on catolog changed
********************************************************************/
function on_catolog(index)
{
	var fst = null;
	
	if(!topmenu.cells || index >= topmenu.cells.length)return;
	
	if(topmenu.sel != index)
	{
		topmenu.cells[topmenu.sel].bgColor = "#808080";
		topmenu.cells[index].bgColor = "#aca899";
		topmenu.sel = index;
		menuname.innerHTML = mnroot.names[index];
	}
	
	var mnobj = topmenu.cells[index].mnobj;
	
	if(submenu.cells){while(submenu.cells.length > 1) submenu.deleteCell(1);}

	for(var i = 0; i < mnobj.names.length; i++)
	{
		var index = i + 1;
		var cell = submenu.insertCell(index);
		var txt = "<p align=\"center\">&nbsp;&nbsp;";
        txt += "<a href=\"#\" onClick=\"on_menu(" + index + ");\">";
        txt += "<span style=\"font-size:7pt; color:#3b42a2\">" + mnobj.names[i] + "</span></a>&nbsp;&nbsp;";
		//cell.width = "75px";
		cell.innerHTML = txt;
		cell.nowrap = true;
		cell.name = mnobj.names[i];
		cell.mnobj = mnobj.objs[i];
		if(fst == null)fst = index;
	}
	on_menu(fst);
}

/********************************************************************
**          on menu fire
********************************************************************/
function on_menu(index)
{
	if(!submenu.cells || index >= submenu.cells.length)return;
	
	tbobj = submenu.cells[index];
	var mnobj = tbobj.mnobj;
	var lstmenu = top.leftFrame.lstmenu;
	if(!lstmenu) lstmenu = top.leftFrame.document.getElementById("lstmenu");
	if(!lstmenu)return;
	if(lstmenu.rows){while(lstmenu.rows.length > 0) lstmenu.deleteRow(0);}
	
	for(var i = 0; i < mnobj.names.length; i++)
	{
		var row = lstmenu.insertRow(i);
		
		row.nowrap = true;
		row.vAlign = "top";
		
		var cell = row.insertCell(0);
		
		cell.width = "100%";
		cell.innerHTML = "<br><p>&nbsp;&nbsp;<a href=\"" + mnobj.objs[i] + "\", target=\"mainFrame\">" + mnobj.names[i] + "</a></p>";
		cell.nowrap = true;
		cell.name = mnobj.names[i];
		cell.mnobj = mnobj.objs[i];
	}
	top.mainFrame.location.href=mnobj.objs[0];
}

</SCRIPT>
</HEAD>

<!-------------------------------------------------------------------------------------->
<!--主页代码-->
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" onLoad="on_init();">
<form action=/boaform/admin/formLogout method=POST name="top" target="_top">
<table border="0" width="100%" cellspacing="0" cellpadding="0" height="60">
  <tr>
    <td  width="100%"> <IMG height="100%" src="image/background_top_en.gif" width=100% border=0> </td>
  </tr>
	<tr>
		<td height="11" background="image/bar_top.gif"></td>
	</tr>
</table>
<table border="1" cellpadding="0" cellspacing="0" width="100%" height="96">
  <tr nowrap> 
    <td width="200" rowspan="3" bgcolor="#808080" style="font-size:24pt" nowrap>&nbsp;<b><font color="#FFFFFF"><label id="menuname">State</label></font></b>&nbsp;</td>
    <td height="20" bgcolor="#aca899" width="100%" style="font-size:9pt" align="right"><font color="white">Gateway Name: XPON+1GE+1FE+1POTS+WIFI&nbsp;&nbsp;&nbsp;&nbsp;</font><font color="black"><input type="submit" value="Logout"></font>&nbsp;&nbsp;</td>
  </tr>
  <tr> 
    <td height="40" valign="bottom"> 
		<table border="1" cellpadding="0" cellspacing="0" width="100%" height="43" bgcolor="#808080">
			<tr id="topmenu" nowrap>
			  <td width="15">　</td>
			</tr>
		</table>
	</td>
  </tr>
  <tr> 
    <td height="35" bgcolor="#aca899"> 
	<table border="1" cellpadding="0" cellspacing="0" height="35">
        <tr id="submenu" style="font-size:8pt; color:#3b42a2" nowrap> 
		  <td width="0"></td>
        </tr>
      </table>
    </td>
  </tr>
</table>
<table border="0" cellpadding="0" cellspacing="0" width="100%" height="100%">
   <tr>
<td width="100%" height="8px" background="image/UI_05.gif"></td>
  </tr>
</table>
<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
</body>

</html>
