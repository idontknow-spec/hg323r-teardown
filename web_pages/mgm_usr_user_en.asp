<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<html>
<head>
<title>USER MANAGEMENT</title>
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
<script type="text/javascript" src="base64_code.js"></script>
<script language="javascript" type="text/javascript">

var cgi = new Object();
var normalUser = "netlink";
var superUser = "admin";
cgi.issu = true;


/********************************************************************
**          on document load
********************************************************************/
function on_init()
{
	sji_docinit(document, cgi);
	/* Removed by Jack.Tam on 2017-04-26. For BUG#0002803.
	if (cgi.issu)
		lstin.deleteRow(1);
	*/
	//document.getElementById("sutip").style.display = cgi.issu ? "block" : "none";
}

/********************************************************************
**          on document submit
********************************************************************/
function on_submit()
{
	with (document.forms[0]) {
		/* Removed by Jack.Tam on 2017-04-26. For BUG#0002803. */
		/*if (!cgi.issu) */
		{
			if (oldPasswd.value.length <= 0) {
				oldPasswd.focus();
				alert("Password can't be Empty, Input Password Again!");
				return;
			}
			if (sji_checkusername(oldPasswd.value, 1, 48) == false) {
				oldPasswd.focus();
				alert("Password Error, Input Password Again!");
				return;
			}
		}
		
		if (newPasswd.value.length <= 0) {
			newPasswd.focus();
			alert("New Password can't be Empty, Input Password Again!");
			return;
		}
		if (newPasswd.value.length < 6) {
			newPasswd.focus();
			alert("The password must contain at least 6 characters.");
			return;
		}
		if (newPasswd.value.length > 48) {
			newPasswd.focus();
			alert("The password must Input Max 48 charactors.");
			return;
		}
		if (sji_checkLoginPsk(newPasswd.value, 1, 48) == false) {
			newPasswd.focus();
			alert("The password must contain at least two of the following combinations: 0-9,a-z,A-Z,._/@!~#$%^*()+=?");
			return;
		}
		if (sji_checkusername(newPasswd.value, 1, 48) == false) {
			newPasswd.focus();
			alert("New Password Error, Input Password Again!");
			return;
		}
		if (affirmPasswd.value.length <= 0) {
			affirmPasswd.focus();
			alert("Confirm Password can't be Empty, Input Password Again!");
			return;
		}
		if (sji_checkusername(affirmPasswd.value, 1, 48) == false) {
			affirmPasswd.focus();
			alert("Confirm Password Error, Input Password Again!");
			return;
		}
		if (newPasswd.value != affirmPasswd.value) {
			affirmPasswd.focus();
			alert("Confirm Password Don't Match New Password, Input Password Again!");
			return;
		}
		
		/*Add by fyy for bug#11505*/
		oldPasswd.value = encode64(oldPasswd.value);
		newPasswd.value = encode64(newPasswd.value);
		affirmPasswd.value = encode64(affirmPasswd.value);
		
		submit();
	}
}

</script>
</head>

<!-------------------------------------------------------------------------------------->
<!--主页代码-->
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" onLoad="on_init();">
	<blockquote>
		<div align="left" style="padding-left:20px; padding-top:5px">
			<form id="form" action="/boaform/admin/formPasswordSetup" method="post">
				<div align="left">
					<b>Access Control -- Password</b><br><br>
					<div id="sutip" align="left" style="display: block">
					<!-- Modified by Jack.Tam on 2017-04-26. For BUG#0002803. -->
					<!-- 
						Router Accessment is Controled by Two Users: root and useradmin。<br>
						<br>
						User "root" Take completely control of your DSL Router<br>
						<br>
						User "useradmin" can access your DSL router， browser configuration and lists<br>
						<br>
						Input Max 16 charactors, then click "Save/Apply" to change or create password.Note: Password should not contains space.<br>
					</div>
					<hr align="left" class="sep" size="1" width="90%">
					<br>
					<table id="lstin" border="0" cellpadding="0" cellspacing="0">
						<tr>
							<td width="120" height="23">OldUserName:</td>
							<td><input name="oldUserName" type="text" size="20" maxlength="16" style="width:200px" disabled="true" value="netlink"></td>
					//-->
						The password must contain at least 6 characters.<br>
						<br>
						The password must contain at least two of the following combinations：<br>
						<br>
						0-9, a-z, A-Z, Special characters (._/@!~#$%^*()+=?).<br>
						<br>
						Input Max 48 charactors, then click "Save/Apply" to change password.Note: Password should not contains space.<br>
					</div>
					<hr align="left" class="sep" size="1" width="90%">
					<br>
					<table id="lstin" border="0" cellpadding="0" cellspacing="0">
						<tr>
							<td width="120" height="23">Username:</td>
							<td><input name="userName" type="text" size="20" maxlength="48" style="width:200px" disabled="true" value="admin"></td>
					<!-- End of BUG#0002803. -->
						</tr>
						<tr>
							<td>OldPasswd:</td>
							<td><input name="oldPasswd" type="password" size="20" maxlength="48" style="width:200px"></td>
						</tr>
						<tr>
							<td>NewPasswd:</td>
							<td><input name="newPasswd" type="password" size="20" maxlength="48" style="width:200px"></td>
						</tr>
						<tr>
							<td>ConfirmPasswd:</td>
							<td><input name="affirmPasswd" type="password" size="20" maxlength="48" style="width:200px"></td>
						</tr>
					</table>
				</div>
				<hr align="left" class="sep" size="1" width="90%">
				<input type="button" class="button" id="button" value="Save/Apply" onclick="on_submit();">
				<input type="hidden" name="submit-url" value="">
			<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
		</div>
	</blockquote>
</body>

</html>
