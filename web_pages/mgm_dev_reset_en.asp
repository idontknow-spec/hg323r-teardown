<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<html>
<head>
<title>Restore Factory Default</title>
<meta http-equiv=pragma content=no-cache>
<meta http-equiv=cache-control content="no-cache, must-revalidate">
<meta http-equiv=content-type content="text/html; charset=gbk">
<meta http-equiv=content-script-type content=text/javascript>
<!--系统公共css-->
<style type=text/css>
@import url(/style/default.css);
</style>
<!--系统公共脚本-->
<script language="javascript" src="common.js"></script>
<script language="javascript" type="text/javascript">
function on_click_button(reset)
{
	document.forms[0].reset.value = reset;
	return true;
}

function on_click_submit(value)
{
	with (document.resetbuttonform)
	{
		resetbutton.value = value;
		submit();
	}
}
</script>
</head>

<!-------------------------------------------------------------------------------------->
<!--主页代码-->
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000">
	<blockquote>
		<div align="left" style="padding-left:20px; padding-top:5px">
			<form id="form" action="/boaform/admin/formReboot" method="post">
				<center>
					<b>Configuration -- Restore Factory Default</b><br>
					<br>
					Reset  Router to Factory Default<br>
 				</center>
				<br>
				<p align="center">
					<!-- Modified by Jack.Tam on 2017-11-15. For BUG#0003085.
					<input type="submit" value="Restoredefault" onClick="return on_click_button(0)">
					-->
					<!--<input type="submit" value="Restore default" onClick="return on_click_button(1)">-->
					<!-- End of BUG#0003085. -->
					<input type="submit" value="Restore factory default" onClick="return on_click_button(3)">
				</p>
				<input type="hidden" value="/mgm_dev_reset_en.asp" name="submit-url">
				<input type="hidden" value="0" name="reset">
			<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
			<form action=/boaform/admin/formResetbutton method="post" name="resetbuttonform">
					<center>
					<b>Configuration -- Reset Button Control</b>
 				</center>
				<p align="center">
					
				</p>
				<input type="hidden" value="/mgm_dev_reset_en.asp" name="submit-url">
				<input type="hidden" value="0" name="resetbutton">
	<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
	</div>
	</blockquote>
</body>

</html>
