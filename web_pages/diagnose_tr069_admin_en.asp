<!-- add by liuxiao 2008-01-16 -->
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html>
<head>
<title>TR069 Inform</title>
<meta http-equiv=pragma content=no-cache>
<meta http-equiv=cache-control content="no-cache, must-revalidate">
<meta http-equiv=content-type content="text/html; charset=gbk">
<style type=text/css>
@import url(/style/default.css);
</style>
<script language="javascript" src="common.js"></script>
<script language="javascript">

function on_init()
{
	if(document.getElementById("result").innerHTML == "Informing...")
	setTimeout(function(){
			   window.location.reload(true);
			}, 1000);
}

</script>
</head>
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" onLoad="on_init();">
	<form id="form" action="/boaform/admin/formTr069Diagnose" method="post">
	<blockquote>
		<div align="left" style="padding-left:20px;"><br>
			<div align="left"><b>TR069 Inform</b></div>
			<br>
			<table class="flat" border="1" cellpadding="1" cellspacing="1">
				<tr>
					<td class="hdb">TR069 Inform State</td>
					<!--Modified by ganlin on 20171109 for bug#0003077-->
					<!--<td>upload success</td>-->
					<td id="result">upload success</td>
					<!--Modified end.-->
				</tr>
			</table>
			<br>
			<input type="submit" class="button"  value="Start">
			<!--Modified by ganlin on 20171109 for bug#0003077-->
			<!--<input type="button" class="button" onClick="location.reload();" value="Refresh"> -->
			<!--Modified end.-->
			<input type="hidden" name="submit-url" value="/diagnose_tr069_admin_en.asp">
		</div>
	</blockquote>
	<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
</body>

</html>
