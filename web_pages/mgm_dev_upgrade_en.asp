<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<html>
<head>
<title>Upgrade</title>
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
function sendClicked()
{
	var BinaryFileName;
	var BinaryExtName;

	if (document.password.binary.value=="") {
		alert("Please select a valid upgrade file.");
		document.password.binary.focus();
		return false;
	}

/*Added by peichao.li 2018-03-22 For BUG#0000886*/
	BinaryFileName = document.password.binary.value.substring(document.password.binary.value.lastIndexOf('\\')+1);
	BinaryExtName = BinaryFileName.substring(BinaryFileName.lastIndexOf('.')+1);

	if(BinaryExtName != "tar"){
		alert("Please input upgrade file as img.tar");
		return false;
	}
/*End of BUG#0000886*/

	if (!confirm("Are you sure to upgrade?"))
		return false;
	else
		return true;
}

/*Added by peichao.li 2018-03-22 For BUG#3205*/
function sendClicked1()
{
   var loc = "mgm_dev_upgrade_other_en.asp";
   var code = "window.location.href=\"" + loc + "\"";
   eval(code);
}

function isConfigurable()
{
	;
}

function upg_unlock()
{
	with (document.UploadPassword) 
	{
		if (UnlockPasswd.value.length <= 0) {
			UnlockPasswd.focus();
			alert("Password can't be Empty, Input Password Again!");
			return;
		}
		if (sji_checkusername(UnlockPasswd.value, 1, 32) == false) {
			UnlockPasswd.focus();
			alert("Password Error, Input Password Again!");
			return;
		}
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
		<form action=/boaform/admin/formUpload method=POST enctype="multipart/form-data" name="password">
			<div id="upg_help" align="center">
				<br>
				<strong>You can upgrade this device. Please keep the power on, or this device will be damaged.</strong>
				<br><br>
			</div>
			<div id="upg_file" align="center">
				<input type="file" value="Upgrade file" name="binary" size=20>
				<br><br>
			</div>
			<div id="upg_btn" align="center">
    			<input type="submit" value="Start" name="send" onclick="return sendClicked()">&nbsp;&nbsp;
				<input type="reset" value="Reset" name="reset">&nbsp;&nbsp;<!-- Added by peichao.li 2018-03-22 For BUG#3205 -->
				<input type="button" class="button" name="others" onClick="sendClicked1()" value="others">
				<input type="hidden" value="/mgm_dev_upgrade_en.asp" name="submit-url">
				<br>
			</div>
 		<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
 		<form id="UploadPassword" name="UploadPassword" action="/boaform/admin/formUploadPassword" method="post">
			<div class="data_common data_common_notitle" id="upg_lock" style="display:none" align="center">
 			<tr>
    			<td width="40%"><input id="UnlockPasswd" name="UnlockPasswd" type="password" size="20" maxlength="32" placeholder="Password"></td>
    			<td width="20%"><b>Upgrade Locked</b></td>
    			<td width="40%"><input id="UnlockBtn" name="UnlockBtn" type="button" class="link_bg" value="Unlock" onclick="upg_unlock();"></td>
    			<input type="hidden" value="/mgm_dev_upgrade_en.asp" name="lockpwd-url">
 			</tr>
			</div>
 		<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
 	</div>
	<script>
	isConfigurable();
	</script>
 </blockquote>
</body>

</html>
