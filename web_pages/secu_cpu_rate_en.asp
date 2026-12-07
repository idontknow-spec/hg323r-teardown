<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<HTML>
<HEAD>
<TITLE>RADVD Configuration Setup</TITLE>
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
function resetClick()
{
	document.crate.reset;
}

function saveChanges()
{
	if (document.crate.cpu_rate.value.length !=0) {
		if ( checkDigit(document.crate.cpu_rate.value) == 0) {
			alert("Please input integer");	
			document.crate.cpu_rate.focus();
			return false;
		}
	}
	
	var rate_val = parseInt(document.crate.cpu_rate.value, 10);
	if ( rate_val < 8 || rate_val > 1048568 ) {
		alert("Please inut range:8~1048568");
		document.crate.cpu_rate.focus();
		return false;
	}
	
	return true;
}

function isConfigurable(admin)
{
	if(admin)
	{
		with ( document.forms[0] ) 
		{
			document.getElementById('cpurate').className="gray_picture";
			document.getElementById('save').className="gray_picture";
		}	
	}	
}

</SCRIPT>
</head>

<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000">
<blockquote>
<DIV align="left" id="cpurate" style="padding-left:20px; padding-top:5px">

<form action=/boaform/formCpuRate method=POST name="crate">
<div class="tip" style="width:90% ">
	<b>CPU Rate</b><br><br>	
</div>
 
       <table cellpadding="0px" cellspacing="2px">
         
         <tr><td width="150px">CPU Rate(kbps):</td>
             <td><input type=text name=cpu_rate size=15 maxlength=15 value=1048568></td>
         </tr>         

       </table>
<br>
      <input type="submit" value="Save/Apply" name="save" onClick="return saveChanges()">&nbsp;&nbsp;
      <!--input type="reset" value="Undo" name="reset" onClick="resetClick()"-->
      <input type="hidden" value="/secu_cpu_rate_en.asp" name="submit-url">
 <input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
 </DIV>
<script>
	var userType=0;
	isConfigurable(userType);
</script>
</blockquote>
</body>

</html>
