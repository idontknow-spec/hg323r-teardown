<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<!--系统默认模板-->
<HTML>
<HEAD>
<TITLE>WAN ACCESS SETTINGS</TITLE>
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
<SCRIPT language="javascript" type="text/javascript">
var cgi = new Object();
var rules = new Array();
with(rules){cgi.macFilterEnble = false;
cgi.excludeMode = false;
}

function on_chkclick(index)
{
	if(index < 0 || index >= rules.length)
		return;
	rules[index].select = !rules[index].select;
}
/********************************************************************
**          on document load
********************************************************************/
function on_init()
{
	sji_docinit(document, cgi);
	
	if(cgi.macFilterEnble == false)
	{
		/*Modefied by jzh in 2019-10-21 for bug#0003805*/
		form.excludeMode[0].disabled = true;
		form.excludeMode[1].disabled = true;
		form.apply.disabled = true;
		/*end of bug#0003805*/
		form.add.disabled = true;
		form.remove.disabled = true;
		document.getElementById("macfilter_list").style.display="none";
	}

	if(rulelst.rows)
	{
		while(rulelst.rows.length > 1)
			rulelst.deleteRow(1);
	}

	for(var i = 0; i < rules.length; i++)
	{
		var row = rulelst.insertRow(i + 1);

		row.nowrap = true;
		row.vAlign = "top";

		var cell; // = row.insertCell(0);
		//cell.innerHTML = rules[i].devname;
		cell = row.insertCell(0);
		cell.innerHTML = rules[i].mac;
		cell = row.insertCell(1);
		cell.innerHTML = "<input type=\"checkbox\" onClick=\"on_chkclick(" + i + ");\">";
	}

	if(rules.length == 0)
	{
		form.remove.disabled = true;
	}
}

function addClick()
{
   var loc = "secu_macfilter_src_add_en.asp";
   var code = "window.location.href=\"" + loc + "\"";
   eval(code);
}

function removeClick()
{
	with ( document.forms[0] )
	{
		form.bcdata.value = sji_encode(rules, "select");
		submit();
	}
}

function on_action(act)
{
	form.action.value = act;

	with(form)
	{
		submit();
	}
}

/**-Modefied by jzh in 2019-10-21 for bug#0003805-**/
function choseMode(act)
{
	form.action.value = act;
	with(form)
	{
		submit();
	}
}
function btnApply()
{

	on_action('mode');
	form.submit();
}
/**-end of bug#0003805-**/

function isConfigurable(admin)
{
	if(admin)
	{
		with ( document.forms[0] ) 
		{
			document.getElementById('MacFilter').className="gray_picture";
		}	
	}	
}
</SCRIPT>
</HEAD>

<!-------------------------------------------------------------------------------------->
<!--主页代码-->
<body topmargin="0" leftmargin="0" marginwidth="0" marginheight="0" alink="#000000" link="#000000" vlink="#000000" onLoad="on_init();">
	<blockquote>
		<DIV align="left" id="MacFilter" style="padding-left:20px; padding-top:5px">
		<form id="form" action=/boaform/admin/formRteMacFilter method=POST name="form">
			<b>MAC Filter -- 16 Rules at Most.</b><br>
			<b>If select Black List,please "del" web manege device mac address at first,or you will cannot manege the device.</b><br>
			<b>If select White List,please "add" web manege device mac address at first,or you will cannot manege the device.</b><br>
			<b><font color="red">change to Black List:Disable --> Enable --> del mac manege filter rule --> Black List --> continu to add mac filter rule </font></b><br>
			<b><font color="red">change to White List:Disable --> Enable --> add mac manege filter rule --> White List --> continu to add mac filter rule </font></b><br>
			<b><font color="red">After selecting a mode or adding a rule, you need to click the apply to take effect. </font></b><br> <!--Modefied by jzh in 2019-10-21 for bug#0003805-->
			<hr align="left" class="sep" size="1" width="90%">
			<table border="0" cellpadding="2" cellspacing="0">
				<tr>
					<td>MAC Filter:</td>
					<td><input type="radio" name="macFilterEnble" value="off" onClick="on_action('sw')">&nbsp;&nbsp;Disable</td>
					<td><input type="radio" name="macFilterEnble" value="on" onClick="on_action('sw')">&nbsp;&nbsp;Enable</td>
				</tr>
				<tr>
					<td>Filter Mode:</td><!--Modefied by jzh in 2019-10-21 for bug#0003805-->
					<td><input type="radio" name="excludeMode" value="off" onClick="choseMode('chmod')">&nbsp;&nbsp;Black List</td>
					<td><input type="radio" name="excludeMode" value="on" onClick="choseMode('chmod')">&nbsp;&nbsp;White List</td>
				</tr>
			</table>
			<br>
			<div id="macfilter_list">
			<table id="rulelst" class="flat" border="1" cellpadding="2" cellspacing="0">
			   <tr class="hd" align="center">
				  <!--<td>局域网设备名</td>-->
				  <td>SRC MAC</td>
				  <td>Delete</td>
			   </tr>
			</table>
			<br>
			<hr align="left" class="sep" size="1" width="90%">
			<input type="button" name="add" class="button" onClick="addClick()" value="Add">
			<input type="button" name="remove" class="button" onClick="removeClick()" value="Remove">
			<!---Modefied by jzh in 2019-10-21 for bug#0003805----->
			<input type="button" name="apply" class="link_bg" value="Apply" onClick="btnApply()">
			<!---end of bug#0003805---->
			<input type="hidden" name="action" value="rm">
			<input type="hidden" name="bcdata" value="le">
			<input type="hidden" name="submit-url" value="">
		<input type='hidden' name='csrftoken' value='00000000000000000000000000000000' />
</form>
		</div>
	</blockquote>
</body>
<script>
	var userType=0;
	isConfigurable(userType);
</script>

</html>
