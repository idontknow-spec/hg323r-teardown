
<TITLE> diag port mirror</TITLE>
<META http-equiv=pragma content=no-cache>
<META http-equiv=cache-control content="no-cache, must-revalidate">
<META http-equiv=content-type content="text/html; charset=gbk">
<META http-equiv=content-script-type content=text/javascript>
<STYLE type=text/css>
@import url(/style/default.css);
</STYLE>
<SCRIPT language="javascript" src="common.js"></SCRIPT>
<SCRIPT language="javascript" type="text/javascript">

/********************************************************************
**          on document load
********************************************************************/
var cgi = new Object();
cgi.sport = 10;
cgi.dport = 10;


function on_init()
{
	sji_docinit(document, cgi);
}

</SCRIPT>
</HEAD>

<!-------------------------------------------------------------------------------------->
<!--Home Code-->
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" onLoad="on_init();">
	<blockquote>
		<form id="form" action=/boaform/admin/formPortMirror method=POST name="form">
		<br><br>
		<div  align="left" style="padding-left:20px;">
			<p>This page allows you to configure the port mirroring function.</p>
			<p>The setting rule is to mirror the packets from "Source Port" to "Destination Port".</p><br>
			<table width="341" border="0" cellspacing="1" cellpadding="3">
				<tr>
					<td width="30%">Source Port:</td>
					<td width="70%"><select name="sport"><option value=10>None</option>
<option value=2>WAN</option>
<option value=0>LAN 1</option>
<option value=1>LAN 2</option>
</select></td>
				</tr>
				<tr>
					<td width="30%">Destination Port:</td>
					<td width="70%"><select name="dport"><option value=10>None</option>
<option value=2>WAN</option>
<option value=0>LAN 1</option>
<option value=1>LAN 2</option>
</select></td>
				</tr>
			</table>
		</div>
		<div class="btn_ctl">
			<input type="submit" class="link_bg" value="Apply Changes" name="apply">
			<input type="submit" class="link_bg" value="Clear" name="clear">
			<input type="hidden" name="submit-url" value="">
		</div>
		<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
	</blockquote>
</body>

</html>

