<html>
<! Copyright (c) Realtek Semiconductor Corp., 2003. All Rights Reserved. ->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=gbk">
<title>ALG On-Off</title>
<STYLE type=text/css>
@import url(/style/default.css);
</STYLE>

<script>
	function AlgTypeStatus()
	{
		document.algof.ftp_algonoff[0].checked=true;
document.algof.h323_algonoff[0].checked=true;
document.algof.rtsp_algonoff[0].checked=true;
document.algof.l2tp_algonoff[0].checked=true;
document.algof.ipsec_algonoff[0].checked=true;
document.algof.sip_algonoff[0].checked=true;
document.algof.pptp_algonoff[0].checked=true;

		return true;
	}
</script>
</head>

<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000">
<blockquote>
<DIV align="left" style="padding-left:20px; padding-top:5px">

<table  width=500>
<tr><td colspan=4><hr size=1 noshade align=top></td></tr>
<form action=/boaform/formALGOnOff method=POST name=algof>
<div class="tip" style="width:90% ">
	<b>ALG Configuration</b><br><br>	
</div>
<table>
<tr>
<td>Select ALG Bellow:</td>
<td colspan="2">	
</td>
</tr>
<tr>
 <td ><font size=2>ftp</td>
  <td ><input type="radio" name=ftp_algonoff value=1 >Enable </td>
     <td ><input type="radio" name=ftp_algonoff value=0 >Disable</td>
 </tr>
<tr>
 <td ><font size=2>h323</td>
  <td ><input type="radio" name=h323_algonoff value=1 >Enable </td>
     <td ><input type="radio" name=h323_algonoff value=0 >Disable</td>
 </tr>
<tr>
 <td ><font size=2>rtsp</td>
  <td ><input type="radio" name=rtsp_algonoff value=1 >Enable </td>
     <td ><input type="radio" name=rtsp_algonoff value=0 >Disable</td>
 </tr>
<tr>
 <td ><font size=2>l2tp</td>
  <td ><input type="radio" name=l2tp_algonoff value=1 >Enable </td>
     <td ><input type="radio" name=l2tp_algonoff value=0 >Disable</td>
 </tr>
<tr>
 <td ><font size=2>ipsec</td>
  <td ><input type="radio" name=ipsec_algonoff value=1 >Enable </td>
     <td ><input type="radio" name=ipsec_algonoff value=0 >Disable</td>
 </tr>
<tr>
 <td ><font size=2>sip</td>
  <td ><input type="radio" name=sip_algonoff value=1 >Enable </td>
     <td ><input type="radio" name=sip_algonoff value=0 >Disable</td>
 </tr>
<tr>
 <td ><font size=2>pptp</td>
  <td ><input type="radio" name=pptp_algonoff value=1 >Enable </td>
     <td ><input type="radio" name=pptp_algonoff value=0 >Disable</td>
 </tr>
	
<tr>
	<td ><input type=submit value="Save/Apply" name=apply></td>
  <td> <input type="hidden" value="/algonoff_en.asp" name="submit-url"></td>
  <td></td>
</tr>
</table>
<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
<script>
AlgTypeStatus();
</script>
</table>
</DIV>
</blockquote>
</body>
</html>
