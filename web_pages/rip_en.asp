<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<HTML>
<HEAD>
<TITLE>动态路由</TITLE>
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
var ifnum;

function selected()
{
	document.rip.ripDel.disabled = false;
}

function resetClicked()
{
	document.rip.ripDel.disabled = true;
}

function disableDelButton()
{
  if (verifyBrowser() != "ns") {
	disableButton(document.rip.ripDel);
	disableButton(document.rip.ripDelAll);
  }
}
</SCRIPT>
</head>

<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000">
<blockquote>
<DIV align="left" style="padding-left:20px; padding-top:5px">

<form action=/boaform/formRip method=POST name="rip">
<div class="tip" style="width:90% ">
	<b>Router -- RIP Configuration</b><br><br>	
</div>
<table border=0 width="500" cellspacing=0 cellpadding=0>
  <tr>
    To Active RIP on Device,Chose "Active" butten at Overall RIP Mode.To Configuration a independent Port,Please Chose a proper RIP version,Then Click "Add" butten to save configuraton.
  </tr>
  <tr><hr size=1 noshade align=top></tr>
  <tr>
      <td>Overall RIP Mode:</td>
      <td>
      	<input type="radio" value="0" name="rip_on" checked >Disable&nbsp;&nbsp;
     	<input type="radio" value="1" name="rip_on"  >Enable&nbsp;&nbsp;
      </td>
      <td><input type="submit" value="Save/Apply" name="ripSet">&nbsp;&nbsp;</td>
  </tr>
</table>

<table border=0 width="500" cellspacing=0 cellpadding=0> 
  <tr><hr size=1 noshade align=top></tr>
  <br>

  <tr>
      <td width="30%">Interface:</td>
      <td width="35%">
      	<select name="rip_if">
      	<option value="65535">br0</option>
      	<option value=65536>1_TR069_INTERNET_R_VID_140</option>

      	</select>
      </td>
  </tr>
  
  <tr>
      <td width="30%">Receive Version:</td>
      <td width="70%">
      <select size="1" name="receive_mode">
      <option value="0">None</option>
      <option value="1">RIP1</option>
      <option value="2">RIP2</option>
      <option value="3">Both</option>
      </select>
      </td>
  </tr>
  
  <tr>
      <td width="30%">Send Version:</td>
      <td width="50%">
      <select size="1" name="send_mode">
      <option value="0">None</option>
      <option value="1">RIP1</option>
      <option value="2">RIP2</option>
      <option value="4">RIP1COMPAT</option>
      </select>
      </td>
      <td width="20%"><input type="submit" value="Add" name="ripAdd"></td>
  </tr>  
</table>   

<table border=0 width="500" cellspacing=4 cellpadding=0>
  <tr><hr size=1 noshade align=top></tr>
  <tr>RIP Configuration List:</tr>
  <tr><font size=1><td align=center width="5%" bgcolor="#808080">Delete</td>
<td align=center width="20%" bgcolor="#808080">Interface</td><td align=center width="20%" bgcolor="#808080">Receive Version</td><td align=center width="20%" bgcolor="#808080">Send Version</td></font></tr>

</table>

<br>
   <input type="submit" value="Delete" name="ripDel" onClick="return deleteClick_()">&nbsp;&nbsp;      
   <input type="submit" value="Delete All" name="ripDelAll" onClick="return deleteAllClick_()">&nbsp;&nbsp;&nbsp;
   
   <input type="hidden" value="/rip_en.asp" name="submit-url">
 <script>
 	disableDelButton();
  </script>
<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
</DIV>
</blockquote>
</body>

</html>
