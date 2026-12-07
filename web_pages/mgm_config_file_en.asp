<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<html>
<head>
<title>日志</title>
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

var cgi = new Object();

/********************************************************************
**          on document submit
********************************************************************/
function on_submit(act)
{
	with (document.forms[0]) {
		action.value = act;
		submit();
	}
}

/*Added by peichao.li 2018-03-22 For BUG#0000886*/
function on_submit1()
{
	var BinaryFileName;
	var BinaryExtName;
	with (document.uploadconfigfile)
	{
		BinaryFileName = binary.value.substring(binary.value.lastIndexOf('\\')+1);
		BinaryExtName = BinaryFileName.substring(BinaryFileName.lastIndexOf('.')+1);
		if (binary.value != "")
		{
			if(BinaryExtName == "xml")
				submit();
			else
				alert("Please input xml config file as filename.xml");
		}

		else
		{
			alert("No file is selected");
		}
	}
}
/*End of BUG#0000886*/

/* Added by Jack.Tam on 2017-08. For BUG#0002977. */
function on_submit2()
{
	var BinaryFileName2;
	var BinaryExtName2;
	with (document.uploadconfigfile2)
	{
/*Added by peichao.li 2018-03-22 For BUG#0000886*/
		BinaryFileName2 = binary2.value.substring(binary2.value.lastIndexOf('\\')+1);
		BinaryExtName2 = BinaryFileName2.substring(BinaryFileName2.lastIndexOf('.')+1);
		if (binary2.value != "")
		{
			if(BinaryExtName2 == "xml")
				submit();
			else
				alert("Please input xml config file as filename.xml");
		}
/*End of BUG#0000886*/
		else
		{
			alert("No file is selected");
		}
	}
}
/* End of BUG#0002977. */

/* Added by Peichao. For BUG#0003912. */
function on_submit3()
{
	with (document.CurrToDfConfig)
	{
		if(confirm("Save current as default ?"))
		{
			submit();
		}
	}
}
function on_submit4()
{
	with (document.CancleDfConfig)
	{
		if(confirm("Cancel self custome default ?"))
		{
			submit();
		}
	}
}
/* End of BUG#0003912. */
</script>
</head>

<!-------------------------------------------------------------------------------------->
<!--主页代码-->
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" >
	<blockquote>
		<div align="left" style="padding-left:20px; padding-top:5px">
			<form id="form" action="/boaform/admin/formMgmConfig" method="post">
				<b>Config Management</b><br>
				<br>You can upload and down load config file<br>
				<tr>
				<hr align="left" class="sep" size="1" width="90%">
				<input type="button" class="button" name="saverec" onClick="on_submit('saveconfigfile');" value="Download">
				<hr align="left" class="sep" size="1" width="90%">
				</tr>
				<input type="hidden" id="action" name="action" value="none">
				<input type="hidden" name="submit-url" value="">
			<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>

			<form id="form" action="/boaform/admin/formMgmCurrToDfConfig" method="post" name="CurrToDfConfig">
				<b>Save current as default</b><br>
				<br>You can upload and down load config file<br>
				<tr>
				<hr align="left" class="sep" size="1" width="90%">
				<input type="button" class="button" name="CurrToDf" onClick="on_submit3();" value="SaveCurrDef">
				<hr align="left" class="sep" size="1" width="90%">
				</tr>
				<input type="hidden" id="action" name="action" value="none">
				<input type="hidden" name="submit-url" value="">
			<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>

			<form id="form" action="/boaform/admin/formMgmCancleDfConfig" method="post" name="CancleDfConfig">
				<b>Cancel custome default</b><br>
				<br>You can cancel the self custome default config file.<br>
				<tr>
				<hr align="left" class="sep" size="1" width="90%">
				<input type="button" class="button" name="CancleDf" onClick="on_submit4();" value="CancelCustDef">
				</tr>
				<input type="hidden" id="action" name="action" value="none">
				<input type="hidden" name="submit-url" value="">
			<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
			
			<form action=/boaform/admin/formMgmConfigUpload method="post" enctype="multipart/form-data"  name="uploadconfigfile">
				<hr align="left" class="sep" size="1" width="90%">
				<!-- Added by Jack.Tam on 2017-08. For BUG#0002977. -->
				<br><b>Upload: Upload custom config file. Configuration will be covered by reseting to default.</b><br>
				<br><b>Upload As Default: Upload custom config file as default setting.</b><br>
				<!-- End of BUG#0002977. -->
				<br><b>Device will auto reboot after upload success. If not, reboot Device to take effect.</b><br>
				<br></br>
				<tr>
				<input type="file" name="binary" size="20">&nbsp;
           		<!-- <input type="submit" value="Upload" > -->
				<input type="button" class="button" onClick="on_submit1();" value="Upload">
				</tr>
			<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>

			<!-- Added by Jack.Tam on 2017-08. For BUG#0002977. -->
			<form action=/boaform/admin/formMgmDfConfigUpload method="post" enctype="multipart/form-data" name="uploadconfigfile2">
				<input type="file" name="binary2" size="20">&nbsp;
				<input type="button" class="button" onClick="on_submit2();" value="Upload As Default">
			<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
			<!-- End of BUG#0002977. -->
		</div>
	</blockquote>
</body>

</html>
