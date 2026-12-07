<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<HTML>
<HEAD>
<TITLE>WAN ACCESS SETTINGS</TITLE>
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
var cgi = new Object();
/********************************************************************
**          on document load
********************************************************************/
function proxySelection()
{
	if(document.mldproxy.daemon[0].checked)
	{
		document.mldproxy.ext_if.disabled = true;
	}
	else
	{
		document.mldproxy.ext_if.disabled = false;
	}
}

function on_init()
{
	//sji_docinit(document, cgi);
}
</SCRIPT>
</HEAD>

<!-------------------------------------------------------------------------------------->
<!--主页代码-->
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" onLoad="on_init();">
  <blockquote>
	<DIV align="left" style="padding-left:20px; padding-top:5px">
		<form id="form" action=/boaform/admin/formMLDProxy method=POST name="mldproxy">
			<b>MLD Proxy Configuration</b><br><br>
			This page allows you Enable Or Disable MLD Proxy function<br><br>
			
			<table border="0" cellpadding="0" cellspacing="0">
			  <tr>
			  	<td>MLD Proxy:</td>
	      	<td>
	      		<input type="radio" value="0" name="daemon" checked disabled onClick="proxySelection()">Disable&nbsp;&nbsp;
	      		<input type="radio" value="1" name="daemon"  disabled onClick="proxySelection()">Enable</td>
	      </tr>
			  <tr>
			  	<td>Interface:&nbsp;</td>
	      	<td> <select name="ext_if" disabled>  </select> </td>
			</table>
			<br><br>
			<input type="submit" class="button" value="Save" name="save">
			<input type="hidden" value="/app_mldProxy_en.asp" name="submit-url">
		<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
	</DIV>
  </blockquote>

<script>
	initUpnpDisable = document.mldproxy.daemon[0].checked;

	ifIdx = 65535;
	if (ifIdx != 65535)
		document.mldproxy.ext_if.value = ifIdx;
	else
		document.mldproxy.ext_if.selectedIndex = 0;

	proxySelection();
</script>
</body>

</html>
