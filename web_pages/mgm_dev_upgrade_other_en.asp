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
function on_init()
{
	sji_docinit(document, cgi);
}

function sendClicked()
{
	if (document.password.binary.value=="") {
		alert("Please select a valid upgrade file.");
		document.password.binary.focus();
		return false;
	}
	else if (document.uploadmodeCtrl.upload_mode.value=="kernel") 
	{
		if (!confirm("Upgrade kernel ?"))
			return false;
		else
		{
			document.uploadmodeCtrl.upload_mode.value="kernel";
			return true;
		}
	}
	else if (document.uploadmodeCtrl.upload_mode.value=="rootfs")
	{
		if (!confirm("Upgrade rootfs ?"))
			return false;
		else
		{
			document.uploadmodeCtrl.upload_mode.value="rootfs";
			return true;
		}
	}
	else if (document.uploadmodeCtrl.upload_mode.value=="none")
	{
		alert("Please choose：K/R/N !");
		return false;
	}
	if (!confirm("Are you sure to upgrade?"))
		return false;
	else{
		return true;
		}
}

function ChangeClicked()
{
	if(document.uploadmodeCtrl.upload_mode.value=="K"){
		document.uploadmodeCtrl.upload_mode.value="kernel";
		document.uploadmodeCtrl.upload_mode.disabled=false;
		return true;
	}
	else if(document.uploadmodeCtrl.upload_mode.value=="R"){
		document.uploadmodeCtrl.upload_mode.value="rootfs";
		document.uploadmodeCtrl.upload_mode.disabled=false;
		return true;
	}
	else if(document.uploadmodeCtrl.upload_mode.value=="N"){
		document.uploadmodeCtrl.upload_mode.value="none";
		document.uploadmodeCtrl.upload_mode.disabled=false;
		return true;
	}
	else
		return false;
}

function ChangeClicked1()
{
	document.uploadmodeCtrl.upload_mode.value="kernel";
	document.uploadmodeCtrl.upload_mode.disabled=false;
	return true;
}

function ChangeClicked2()
{
	document.uploadmodeCtrl.upload_mode.disabled=false;
	document.uploadmodeCtrl.upload_mode.value="rootfs";
	return true;
}
function ChangeClicked3()
{
	document.uploadmodeCtrl.upload_mode.disabled=false;
	document.uploadmodeCtrl.upload_mode.value="none";
	return true;
}
function ChangeClicked4()
{
	document.uploadmodeCtrl.upload_mode.disabled=false;
	document.uploadmodeCtrl.upload_mode.value="reboot";
	return true;
}

function sendClicked1()
{
   var loc = "mgm_dev_upgrade_en.asp";
   var code = "window.location.href=\"" + loc + "\"";
   eval(code);
}

</script>

</head>

<!-------------------------------------------------------------------------------------->
<!--主页代码-->
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000">
<blockquote>
	<div align="left" style="padding-left:20px; padding-top:5px">
		<form action=/boaform/admin/formUploadModeOther method=POST name="uploadmodeCtrl">
			<center>
				<br>
				<strong>You can upgrade this device. Please keep the power on, or this device will be damaged.<br>
						please choose upgrade uImage.tar or upgrade rootf.tar before Start press down.
				</strong>
			</center>
			<p align="center">
				<br><br>
				<td  width="150px"><input type="submit"  name="uploadMode" onclick="return ChangeClicked1()" value="K"> uImage.tar</td>&nbsp;&nbsp;
				<td  width="150px"><input type="submit"  name="uploadMode" onclick="return ChangeClicked2()" value="R"> rootfs.tar</td>&nbsp;&nbsp;
				<td  width="150px"><input type="submit"  name="uploadMode" onclick="return ChangeClicked3()" value="N"> NoUpload</td>&nbsp;&nbsp;
				<td  width="150px"><input type="submit"  name="uploadMode" onclick="return ChangeClicked4()" value="S"> Reboot</td>&nbsp;&nbsp;
				<br><br>
				<tr><td><input type="text" name="upload_mode" maxlength="8" style="width:64px" value="none" disabled=true/> </td></tr>&nbsp;
				<input type="hidden" value="/mgm_dev_upgrade_other_en.asp" name="submit-url">
				<br><br>
    		</p>
			<script>
					
			</script>
 		<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
		<form action=/boaform/admin/formUploadOther method=POST enctype="multipart/form-data" name="password">
			<p align="center">
				<td><input type="file" value="选择文件" name="binary" size=20></td>
				<br><br>
    			<input type="submit" value="Start" name="send" onclick="return sendClicked()">&nbsp;&nbsp;
				<input type="reset" value="Reset" name="reset">
				<input type="button" value="back" name="back" onclick="return sendClicked1()">
				<input type="hidden" value="mgm_dev_upgrade_other_en.asp" name="submit-url">
			<br>
    		</p>
 		<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
 	</div>
 </blockquote>
</body>

</html>
