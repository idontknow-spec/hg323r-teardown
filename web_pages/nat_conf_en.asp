<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<HTML>
<HEAD>
<TITLE>NAT Type Configuration</TITLE>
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
<script type="text/javascript" src="share.js"></script>
<STYLE type=text/css>
@import url(/style/default.css);
</STYLE>
<SCRIPT language="javascript" type="text/javascript">
var cgi = new Object();
cgi.nattype = 4;


function on_init()
{
	sji_docinit(document, cgi);
}

</SCRIPT>
</head>

<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" onLoad="on_init();">
<blockquote>
<DIV align="left" style="padding-left:20px; padding-top:5px">

<form action=/boaform/formNat method=POST name="nat2">
<div class="tip" style="width:90% ">
	<b>NAT Type Configuration</b><br><br>	
</div>
<table border=0 width="500" cellspacing=0 cellpadding=0>
  <tr><hr size=1 noshade align=top></tr>
  <tr>
      <td>NAT Type:</td>
      <td>
				<select name="nattype">
				<option value="1">NAT1</option>	
				<option value="2">NAT2</option>	
				<option value="3">NAT3</option>
				<option value="4">NAT4</option>
				</select>      
      </td>
  </tr>
</table>
<hr align="left" class="sep" size="1">
<input type="submit" class="button" value="Apply" name="apply">
<input type="hidden" name="submit-url" value="">
<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
</DIV>
</blockquote>
</body>

</html>
